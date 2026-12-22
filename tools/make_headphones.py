"""Makes PopularHeadphones.kt from AutoEq's published corrections. Needs internet.

    python tools/make_headphones.py

To add headphones, add a line to MODELS and run it again. The name must match a folder in
https://github.com/jaakkopasanen/AutoEq/tree/master/results/oratory1990
"""
import math
import urllib.parse
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

COMMIT = "7ae0f56d53074872b028649617a22bbb4232feb7"
BASE = f"https://raw.githubusercontent.com/jaakkopasanen/AutoEq/{COMMIT}/results/oratory1990"
OUT = Path(__file__).parent.parent / "android/app/src/main/kotlin/io/github/djh23/aumeo/PopularHeadphones.kt"
BANDS = [125, 250, 500, 1000, 2000, 4000, 8000, 12000]
WIRED = " (switched on)"

# Folder, name in the app if different, and whether they need a lot of voltage (about 103 dB/V or less).
MODELS = {"over-ear": [
    ("AKG K240 Studio",), ("AKG K361",), ("AKG K371",), ("AKG K612", "AKG K612 Pro"), ("AKG K701",), ("AKG K702",),
    ("AKG K712", "AKG K712 Pro"), ("Audeze LCD-2 Classic",), ("Audeze LCD-X (2021)",),
    ("Audio-Technica ATH-AD700X",), ("Audio-Technica ATH-M20x",), ("Audio-Technica ATH-M40x",),
    ("Audio-Technica ATH-M50x",), ("Audio-Technica ATH-R70x", None, True),
    ("Beyerdynamic DT 700 Pro X",), ("Beyerdynamic DT 900 Pro X",),
    ("Bose Noise Cancelling Headphones 700", "Bose Headphones 700" + WIRED),
    ("Bose QuietComfort 45", "Bose QuietComfort 45" + WIRED),
    ("Focal Clear",), ("Focal Clear Mg",), ("Focal Elex",), ("Focal Utopia",),
    ("Grado SR60x",), ("HIFIMAN Ananda",), ("HIFIMAN Edition XS",), ("HIFIMAN HE400se",),
    ("HIFIMAN Sundara (post-2020 earpads)", "HIFIMAN Sundara"), ("Koss KSC75",), ("Koss Porta Pro",),
    ("Meze 99 Classics",), ("Philips Fidelio X2HR",), ("Philips Fidelio X3",), ("Philips SHP9500",),
    ("Sennheiser HD 280 Pro",), ("Sennheiser HD 560S",), ("Sennheiser HD 58X",), ("Sennheiser HD 599",),
    ("Sennheiser HD 600", None, True), ("Sennheiser HD 620S",), ("Sennheiser HD 650", None, True),
    ("Sennheiser HD 660 S", "Sennheiser HD 660S"), ("Sennheiser HD 660S2",), ("Sennheiser HD 6XX", None, True),
    ("Sennheiser HD 800 S", None, True), ("Shure SRH440",), ("Shure SRH840",), ("Sony MDR-7506",),
    ("Sony WH-1000XM3", "Sony WH-1000XM3" + WIRED), ("Sony WH-1000XM4", "Sony WH-1000XM4" + WIRED),
    ("Sony WH-1000XM5", "Sony WH-1000XM5" + WIRED),
    # One measurement covers every impedance, but the tones have to differ.
    ("Beyerdynamic DT 770 Pro", "Beyerdynamic DT 770 Pro (32 or 80 ohm)"),
    ("Beyerdynamic DT 770 Pro", "Beyerdynamic DT 770 Pro (250 ohm)", True),
    ("Beyerdynamic DT 880", "Beyerdynamic DT 880 (250 ohm)", True),
], "in-ear": [
    ("7Hz Salnotes Zero",), ("Etymotic ER2XR",), ("KZ ZSN Pro X",), ("Moondrop Aria",), ("Moondrop Blessing 2",),
    ("Moondrop Chu",), ("Shure SE215",), ("Truthear x Crinacle Zero", "Truthear Zero"),
    ("Truthear x Crinacle Zero RED", "Truthear Zero RED"),
]}


def correction(text):
    """Averaged over a third of an octave and compared with 1 kHz, like Headphones.fromGraphicEq."""
    points = [tuple(map(float, p.split())) for p in text.split(":", 1)[1].split(";")]

    def at(hz):
        for (x0, y0), (x1, y1) in zip(points, points[1:]):
            if x0 <= hz <= x1:
                return y0 + (y1 - y0) * math.log(hz / x0) / math.log(x1 / x0)
        raise ValueError(hz)

    levels = [sum(at(hz * 2 ** (i / 18)) for i in range(-3, 4)) / 7 for hz in BANDS]
    return [level - levels[3] for level in levels]


def load(kind, model):
    folder, label, hard = (*model, None, False)[:3] if len(model) == 1 else (*model, False)[:3]
    path = urllib.parse.quote(f"/{kind}/{folder}/{folder} GraphicEQ.txt")
    with urllib.request.urlopen(BASE + path, timeout=30) as answer:
        values = ", ".join(f"{v + 0:.1f}f".replace("-0.0f", "0.0f") for v in correction(answer.read().decode()))
    return f'        entry("{label or folder}", {str(hard).lower()}, {values}),'


def main():
    jobs = [(kind, model) for kind, models in MODELS.items() for model in models]
    with ThreadPoolExecutor(8) as pool:
        lines = sorted(pool.map(lambda job: load(*job), jobs), key=str.lower)
    OUT.write_bytes(f'''package io.github.djh23.aumeo

/**
 * Made by tools/make_headphones.py. Do not edit.
 *
 * Corrections from AutoEq (MIT License, Copyright (c) 2018-2022 Jaakko Pasanen), based on
 * measurements by oratory1990. Each row has the gain in each of [Eq.BANDS], compared with 1 kHz.
 */
internal object PopularHeadphones {{
    val ALL: List<Headphones> = listOf(
{chr(10).join(lines)}
    )

    private fun entry(label: String, hardToDrive: Boolean, vararg correction: Float) =
        Headphones.fromCorrection("autoeq:$label", label, hardToDrive, correction.toList())
}}
'''.encode())
    print(len(lines), "headphones")


if __name__ == "__main__":
    main()
