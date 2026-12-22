"""Checks the AumeoHub questions with a simulated device. No Bluetooth needed."""
import pathlib
import socket
import sys
import threading
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import aumeo_hub_query as hub  # noqa: E402


class HubQueryTest(unittest.TestCase):
    def check(self, replies, answers, sent):
        sock, device = socket.socketpair()
        got = []

        def answer():
            with device.makefile("rb") as lines:
                for line in lines:
                    got.append(line)
                    for part in replies.get(line, ()):
                        device.sendall(part)

        thread = threading.Thread(target=answer)
        thread.start()
        try:
            result = hub.run(sock, lambda kind, text: None, wait=0.2)
        finally:
            sock.close()
            thread.join(2)
            device.close()
        self.assertEqual((result, got), (answers, sent))

    IFU, VER, BAT = b"IFU:228\r\n", b"VER:237\r\n", b"BAT:215\r\n"

    def test_encoding(self):
        self.assertEqual([hub.encode(q) for q in hub.QUESTIONS], [self.IFU, self.VER, self.BAT])

    def test_answers_even_in_pieces(self):
        self.check({self.IFU: [b"IFU=N:228\r\n"], self.VER: [b"VER=1", b"2:237\r\n"],
                    self.BAT: [b"noise\r\nBAT=80:215\r\n"]},
                   {"IFU": "IFU=N", "VER": "VER=12", "BAT": "BAT=80"},
                   [self.IFU, self.VER, self.BAT])

    def test_silence_is_retried_once(self):
        self.check({}, {}, [self.IFU] * 2 + [self.VER] * 2 + [self.BAT] * 2)

    def test_stops_in_firmware_mode(self):
        self.check({self.IFU: [b"IFU=Y:228\r\n"]}, {"IFU": "IFU=Y"}, [self.IFU])


if __name__ == "__main__":
    unittest.main()
