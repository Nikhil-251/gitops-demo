import unittest

from app import payload


class TestApp(unittest.TestCase):
    def test_payload_has_version(self):
        self.assertIn("version", payload())

    def test_message_greets(self):
        self.assertTrue(payload()["message"].startswith("Hello"))


if __name__ == "__main__":
    unittest.main()
