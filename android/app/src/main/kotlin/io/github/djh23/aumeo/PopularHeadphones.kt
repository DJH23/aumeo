package io.github.djh23.aumeo

/**
 * Made by tools/make_headphones.py. Do not edit.
 *
 * Corrections from AutoEq (MIT License, Copyright (c) 2018-2022 Jaakko Pasanen), based on
 * measurements by oratory1990. Each row has the gain in each of [Eq.BANDS], compared with 1 kHz.
 */
internal object PopularHeadphones {
    val ALL: List<Headphones> = listOf(
        entry("7Hz Salnotes Zero", false, -0.6f, -1.1f, -0.2f, 0.0f, -0.8f, -0.1f, 1.9f, 0.1f),
        entry("AKG K240 Studio", false, 0.9f, -2.1f, -0.4f, 0.0f, 2.9f, 5.2f, -0.2f, 0.8f),
        entry("AKG K361", false, -2.8f, -0.6f, 0.6f, 0.0f, 0.1f, 5.3f, 1.8f, 0.6f),
        entry("AKG K371", false, -0.7f, -0.8f, 0.7f, 0.0f, 1.3f, 5.0f, 1.4f, 3.6f),
        entry("AKG K612 Pro", false, -0.3f, -2.5f, -0.6f, 0.0f, -2.4f, -0.6f, -0.6f, -0.4f),
        entry("AKG K701", false, -2.5f, -5.1f, -2.6f, 0.0f, -2.4f, 0.7f, -1.1f, 0.0f),
        entry("AKG K702", false, -0.8f, -3.0f, -0.9f, 0.0f, -3.1f, 1.1f, 0.4f, 0.9f),
        entry("AKG K712 Pro", false, -3.5f, -5.9f, -4.5f, 0.0f, -3.3f, -1.2f, -1.7f, -0.4f),
        entry("Audeze LCD-2 Classic", false, 3.3f, 0.7f, 1.4f, 0.0f, 6.2f, 9.7f, 8.4f, 7.0f),
        entry("Audeze LCD-X (2021)", false, 0.7f, -1.6f, -0.8f, 0.0f, 3.4f, 7.6f, 3.7f, 1.3f),
        entry("Audio-Technica ATH-AD700X", false, 2.2f, 0.3f, 0.9f, 0.0f, 4.0f, 4.4f, 5.7f, 1.2f),
        entry("Audio-Technica ATH-M20x", false, -0.5f, 3.5f, 1.4f, 0.0f, -1.0f, 7.7f, 3.1f, 1.9f),
        entry("Audio-Technica ATH-M40x", false, -4.2f, -0.9f, 1.5f, 0.0f, 0.5f, 1.5f, -1.3f, -4.8f),
        entry("Audio-Technica ATH-M50x", false, -4.0f, 0.0f, 1.0f, 0.0f, 0.6f, 0.7f, 2.0f, -0.9f),
        entry("Audio-Technica ATH-R70x", true, -1.1f, -2.0f, -0.4f, 0.0f, 0.0f, 2.3f, 3.0f, 1.6f),
        entry("Beyerdynamic DT 700 Pro X", false, -1.5f, 3.8f, 1.1f, 0.0f, -0.4f, 4.1f, 1.5f, 3.0f),
        entry("Beyerdynamic DT 770 Pro (250 ohm)", true, -2.4f, 2.6f, 0.7f, 0.0f, 0.8f, 3.7f, -2.4f, -2.2f),
        entry("Beyerdynamic DT 770 Pro (32 or 80 ohm)", false, -2.4f, 2.6f, 0.7f, 0.0f, 0.8f, 3.7f, -2.4f, -2.2f),
        entry("Beyerdynamic DT 880 (250 ohm)", true, -1.7f, -3.5f, -1.2f, 0.0f, 0.9f, 1.5f, -1.8f, -1.5f),
        entry("Beyerdynamic DT 900 Pro X", false, -0.4f, -2.1f, -1.0f, 0.0f, 0.3f, 2.3f, -1.2f, 1.3f),
        entry("Bose Headphones 700 (switched on)", false, -3.8f, -3.3f, -1.0f, 0.0f, -0.6f, 0.1f, 5.4f, 4.2f),
        entry("Bose QuietComfort 45 (switched on)", false, -3.4f, -2.4f, -0.6f, 0.0f, -2.3f, -1.5f, 0.2f, -2.5f),
        entry("Etymotic ER2XR", false, -0.5f, -1.3f, -0.1f, 0.0f, -2.9f, 1.9f, 5.9f, 3.1f),
        entry("Focal Clear Mg", false, 1.3f, 0.3f, 1.7f, 0.0f, 3.4f, 7.5f, 9.2f, 6.2f),
        entry("Focal Clear", false, 2.1f, 0.7f, 1.9f, 0.0f, 2.9f, 4.6f, 6.3f, 4.9f),
        entry("Focal Elex", false, 1.6f, 0.4f, 1.7f, 0.0f, 2.6f, 3.8f, 5.7f, 5.9f),
        entry("Focal Utopia", false, 1.0f, -0.2f, 1.4f, 0.0f, 4.0f, 2.9f, 6.2f, 5.1f),
        entry("Grado SR60x", false, 0.7f, -0.1f, 0.6f, 0.0f, -7.3f, -3.7f, -1.0f, -2.9f),
        entry("HIFIMAN Ananda", false, 0.6f, -1.3f, -0.7f, 0.0f, 4.1f, -0.8f, 1.3f, 1.1f),
        entry("HIFIMAN Edition XS", false, -0.3f, -1.1f, -0.2f, 0.0f, 3.2f, 0.2f, -0.2f, -2.7f),
        entry("HIFIMAN HE400se", false, 2.1f, -0.1f, 0.5f, 0.0f, 6.3f, 2.3f, 1.3f, 0.8f),
        entry("HIFIMAN Sundara", false, 2.1f, 0.2f, 1.1f, 0.0f, 3.2f, 1.8f, 2.9f, 1.2f),
        entry("Koss KSC75", false, -0.6f, -1.8f, 0.3f, 0.0f, -3.3f, 0.2f, -3.2f, -2.5f),
        entry("Koss Porta Pro", false, -3.7f, -3.4f, -0.5f, 0.0f, -0.8f, 1.5f, 5.4f, 5.2f),
        entry("KZ ZSN Pro X", false, -5.6f, -4.9f, -1.4f, 0.0f, -4.4f, -1.5f, -3.6f, -6.0f),
        entry("Meze 99 Classics", false, -8.4f, -8.6f, -1.9f, 0.0f, -2.0f, -0.6f, -3.2f, -2.8f),
        entry("Moondrop Aria", false, -2.6f, -2.1f, 0.0f, 0.0f, -0.1f, 0.3f, 1.2f, -2.9f),
        entry("Moondrop Blessing 2", false, -0.4f, -1.5f, -0.2f, 0.0f, -1.5f, 1.2f, 0.5f, -0.4f),
        entry("Moondrop Chu", false, -0.6f, -1.0f, 0.1f, 0.0f, -1.0f, -0.1f, 1.2f, -0.3f),
        entry("Philips Fidelio X2HR", false, -0.9f, -1.7f, -0.2f, 0.0f, 0.5f, 0.6f, 1.3f, 1.2f),
        entry("Philips Fidelio X3", false, -2.0f, -3.0f, -0.5f, 0.0f, 5.5f, 2.8f, -2.3f, -0.2f),
        entry("Philips SHP9500", false, 0.1f, 0.0f, 1.0f, 0.0f, 3.5f, -0.6f, 0.1f, 0.1f),
        entry("Sennheiser HD 280 Pro", false, -2.0f, -0.2f, -0.6f, 0.0f, 1.8f, 6.8f, 3.8f, 4.1f),
        entry("Sennheiser HD 560S", false, 1.3f, 0.4f, 1.2f, 0.0f, 1.6f, 0.8f, 4.0f, 2.6f),
        entry("Sennheiser HD 58X", false, 0.2f, -1.0f, 0.4f, 0.0f, 2.2f, 2.9f, 5.0f, 4.7f),
        entry("Sennheiser HD 599", false, -2.8f, -3.9f, -1.6f, 0.0f, 2.8f, -1.6f, 2.4f, 3.8f),
        entry("Sennheiser HD 600", true, 0.2f, -0.9f, 0.5f, 0.0f, 0.7f, 0.8f, 3.3f, 1.5f),
        entry("Sennheiser HD 620S", false, -4.7f, 0.6f, -1.5f, 0.0f, 1.0f, 1.2f, 2.2f, 0.5f),
        entry("Sennheiser HD 650", true, -0.1f, -1.2f, 0.3f, 0.0f, 1.4f, 1.2f, 4.9f, 3.4f),
        entry("Sennheiser HD 660S", false, 1.0f, -1.1f, 0.2f, 0.0f, 2.5f, 3.2f, 7.1f, 6.3f),
        entry("Sennheiser HD 660S2", false, 0.7f, -1.0f, 0.3f, 0.0f, 2.2f, 3.1f, 5.4f, 3.4f),
        entry("Sennheiser HD 6XX", true, -0.1f, -1.2f, 0.3f, 0.0f, 1.4f, 1.2f, 4.9f, 3.4f),
        entry("Sennheiser HD 800 S", true, 0.1f, -1.8f, -0.6f, 0.0f, 2.4f, 1.1f, 0.2f, -1.2f),
        entry("Shure SE215", false, -5.9f, -5.8f, -2.1f, 0.0f, -2.5f, 0.2f, 1.2f, 1.8f),
        entry("Shure SRH440", false, -1.7f, 0.5f, -0.2f, 0.0f, -0.3f, 1.5f, -2.4f, -1.8f),
        entry("Shure SRH840", false, -4.6f, -0.3f, 0.6f, 0.0f, -1.6f, -1.0f, -1.5f, -1.3f),
        entry("Sony MDR-7506", false, -1.7f, 0.6f, -0.5f, 0.0f, -1.5f, -3.7f, -4.0f, 0.5f),
        entry("Sony WH-1000XM3 (switched on)", false, -8.6f, -4.7f, -3.9f, 0.0f, 2.0f, 2.6f, -1.5f, -1.8f),
        entry("Sony WH-1000XM4 (switched on)", false, -7.4f, -4.0f, -1.7f, 0.0f, 3.7f, -1.1f, -0.4f, -0.8f),
        entry("Sony WH-1000XM5 (switched on)", false, -7.9f, -6.4f, -2.0f, 0.0f, 2.1f, -3.1f, -0.8f, 1.7f),
        entry("Truthear Zero RED", false, 0.7f, -0.1f, -0.1f, 0.0f, 0.5f, 0.3f, 1.3f, -0.6f),
        entry("Truthear Zero", false, -1.7f, 0.6f, 1.2f, 0.0f, -1.3f, -2.0f, -1.2f, -1.9f),
    )

    private fun entry(label: String, hardToDrive: Boolean, vararg correction: Float) =
        Headphones.fromCorrection("autoeq:$label", label, hardToDrive, correction.toList())
}
