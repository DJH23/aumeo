"""Asks the Aumeo three read-only questions in the AumeoHub app's text protocol (Windows).

These are what AumeoHub 1.1.2 asks each time it connects. They change no settings:

    IFU   is it in firmware update mode?
    VER   firmware version
    BAT   battery level

An answer means the device understands this protocol.

    python tools/aumeo_hub_query.py
"""
import socket
import sys
import time

from aumeo_listen import connect, describe, find_aumeo, open_log

QUESTIONS = ("IFU", "VER", "BAT")
WAIT = 4  # seconds, as in the app
TRIES = 2


def checksum(command):
    return str(sum(command.encode("ascii")))


def encode(command):
    """Return a command as sent: the text, the sum of its character codes, a line end."""
    return f"{command}:{checksum(command)}\r\n".encode("ascii")


def ask(sock, write, command, wait=WAIT):
    """Send one command. Returns the text of its answer, or None."""
    write("SEND", describe(encode(command)))
    sock.sendall(encode(command))
    received = b""
    end = time.monotonic() + wait
    while (left := end - time.monotonic()) > 0:
        sock.settimeout(left)
        try:
            data = sock.recv(1024)
        except socket.timeout:
            break
        if not data:
            raise OSError("device closed the link")
        write("DATA", describe(data))
        received += data
        for line in received.split(b"\n")[:-1]:
            text, _, check = line.decode("ascii", "replace").strip().rpartition(":")
            # The device repeats the checksum of the command it is answering.
            if check == checksum(command):
                return text
    return None


def run(sock, write, wait=WAIT):
    """Ask everything. Returns the answers received."""
    answers = {}
    try:
        for command in QUESTIONS:
            for _ in range(TRIES):
                answer = ask(sock, write, command, wait)
                if answer is not None:
                    answers[command] = answer
                    break
            if answers.get("IFU", "").endswith("=Y"):
                write("INFO", "it is in firmware update mode: asking nothing more")
                break
    except KeyboardInterrupt:
        write("INFO", "stopped early")
    except OSError as error:
        write("INFO", f"link lost: {error}")
    return answers


def main():
    address = find_aumeo()
    sock = address and connect(address)
    if not sock:
        return 1
    path, log, write = open_log("hub-query")
    with sock, log:
        write("INFO", "connected")
        answers = run(sock, write)
        write("INFO", f"answers: {answers or 'none'}")
    print(f"\nLog: {path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
