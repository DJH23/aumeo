"""Listen-only logger for the Aumeo's Bluetooth serial (SPP) link, for Windows.

Opens the link and records whatever the device sends. It never sends it any data.
Needs Python 3.9+ and nothing else.

    python tools/aumeo_listen.py               find the paired Aumeo and listen
    python tools/aumeo_listen.py --list        show paired devices
    python tools/aumeo_listen.py --address AA:BB:CC:DD:EE:FF [--channel 1]

While it runs, type a note ("dial up") and press Enter just before each action:
notes go in the log with the data, so replies can be matched to actions.
Ctrl+C stops it. Logs are saved in tools/captures/ (ignored by Git).
"""
import argparse
import datetime
import pathlib
import queue
import re
import socket
import sys
import threading
import time

DEVICES_KEY = r"SYSTEM\CurrentControlSet\Services\BTHPORT\Parameters\Devices"

STEPS = """Suggested order (type a note before each, then wait about 5 seconds):
  1. nothing (leave it alone for 30 seconds)
  2. dial up one click, dial down one click
  3. press the dial (effect on/off), then press it again
  4. plug in the charger, then unplug it
  5. move the wireless/line-in switch (this may drop the link)
"""


def paired_devices():
    """Return [(address, name)] for the Bluetooth devices Windows remembers."""
    import winreg

    found = []
    with winreg.OpenKey(winreg.HKEY_LOCAL_MACHINE, DEVICES_KEY) as root:
        for i in range(winreg.QueryInfoKey(root)[0]):
            mac = winreg.EnumKey(root, i)
            try:
                with winreg.OpenKey(root, mac) as key:
                    raw = winreg.QueryValueEx(key, "Name")[0]
            except OSError:
                continue
            if isinstance(raw, bytes):
                raw = raw.decode("utf-8", "replace")
            address = ":".join(mac[j:j + 2] for j in range(0, 12, 2)).upper()
            found.append((address, raw.rstrip("\0")))
    return found


def describe(data):
    text = "".join(chr(b) if 32 <= b < 127 else "." for b in data)
    return f"{len(data):4d} bytes | {data.hex(' ')} | {text}"


def read_notes(notes):
    for line in sys.stdin:
        if line.strip():
            notes.put(line.strip())


def listen(sock, write, notes, seconds=None):
    """Log incoming data and notes. Returns False if the link closed."""
    end = time.monotonic() + seconds if seconds else None
    sock.settimeout(0.2)
    while end is None or time.monotonic() < end:
        while not notes.empty():
            write("NOTE", notes.get())
        try:
            data = sock.recv(1024)
        except socket.timeout:
            continue
        except OSError as error:
            write("INFO", f"link lost: {error}")
            return False
        if not data:
            write("INFO", "device closed the link")
            return False
        write("DATA", describe(data))
    return True


def find_aumeo():
    """Return the address of the one paired Aumeo, or None after explaining."""
    matches = [d for d in paired_devices() if "aumeo" in d[1].lower()]
    if len(matches) == 1:
        return matches[0][0]
    print(f"Found {len(matches)} paired devices named Aumeo; need exactly one.")
    print("Pair it in Windows Bluetooth settings. To see what is paired, run "
          "aumeo_listen.py --list")
    return None


def connect(address, channel=1):
    """Return an open socket, or None after explaining."""
    print(f"Connecting on channel {channel}...")
    sock = socket.socket(socket.AF_BLUETOOTH, socket.SOCK_STREAM, socket.BTPROTO_RFCOMM)
    try:
        sock.connect((address, channel))
        return sock
    except OSError as error:
        sock.close()
        print(f"Could not connect: {error}")
        print("Check it is on, in range and in wireless mode, and turn off Bluetooth on "
              "your phone: it may only accept one connection.")
        return None


def open_log(name):
    """Return (path, file, write) for a new log in tools/captures."""
    folder = pathlib.Path(__file__).resolve().parent / "captures"
    folder.mkdir(exist_ok=True)
    path = folder / f"{name}-{datetime.datetime.now():%Y%m%d-%H%M%S}.log"
    log = path.open("w", encoding="utf-8")

    def write(kind, text):
        line = f"{datetime.datetime.now():%H:%M:%S.%f}"[:-3] + f"  {kind}  {text}"
        print(line)
        log.write(line + "\n")
        log.flush()

    return path, log, write


def main():
    parser = argparse.ArgumentParser(description="Listen-only Aumeo logger")
    parser.add_argument("--list", action="store_true", help="show paired devices")
    parser.add_argument("--address", help="Bluetooth address of the Aumeo")
    parser.add_argument("--channel", type=int, default=1, help="RFCOMM channel (default 1)")
    parser.add_argument("--seconds", type=float, help="stop after this long")
    args = parser.parse_args()

    if args.list:
        for address, name in paired_devices():
            print(f"{address}  {name}")
        return 0

    address = args.address
    if address and not re.fullmatch(r"([0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}", address):
        parser.error("--address must look like AA:BB:CC:DD:EE:FF")
    address = address or find_aumeo()
    sock = address and connect(address, args.channel)
    if not sock:
        return 1

    path, log, write = open_log("aumeo")
    notes = queue.Queue()
    with sock, log:
        write("INFO", f"connected on channel {args.channel}, listening only")
        print("\n" + STEPS + "\nCtrl+C to stop.\n")
        threading.Thread(target=read_notes, args=(notes,), daemon=True).start()
        try:
            listen(sock, write, notes, args.seconds)
        except KeyboardInterrupt:
            pass
        write("INFO", "stopped")
    received = any("  DATA  " in line for line in path.read_text("utf-8").splitlines())
    print(f"\n{'The device sent data.' if received else 'Nothing was received.'} Log: {path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
