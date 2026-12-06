import unittest

from solution import parse_button, reachable_sum


class MicrowaveTests(unittest.TestCase):
    def test_example(self) -> None:
        buttons = ["[9]", "[*9]", "[/2]", "[1->9]", "[oct]", "[bksp]"]
        self.assertEqual(reachable_sum(buttons, presses=3), 4268)

    def test_example_within_four_digits(self) -> None:
        buttons = ["[9]", "[*9]", "[/2]", "[1->9]", "[oct]", "[bksp]"]
        self.assertEqual(reachable_sum(buttons, limit=10_000), 35332647)

    def test_buttons(self) -> None:
        cases = [
            ("[*11]", 123, 1353),
            ("[/7]", 118, 16),
            ("[1->8]", 101, 808),
            ("[0->8]", 0, 8),
            ("[oct]", 123, 173),
            ("[bksp]", 6, 0),
            ("[3]", 3, 33),
            ("[3]", 0, 3),
        ]
        for label, value, expected in cases:
            with self.subTest(label=label, value=value):
                self.assertEqual(parse_button(label)(value), expected)


if __name__ == "__main__":
    unittest.main()
