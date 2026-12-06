# cspell:ignore rgbrgbrgbr
import unittest

from solution import min_instructions


class BarcodeTests(unittest.TestCase):
    def test_examples(self) -> None:
        examples = (
            ("rgbrgbrgbr", 3),
            ("?rv", 2),
            ("o??v???y", 5),
            ("??bg?v??", 4),
            ("??b?????", 1),
            ("???", 1),
        )
        for barcode, expected in examples:
            with self.subTest(barcode=barcode):
                self.assertEqual(min_instructions(barcode), expected)

    def test_part_two_example(self) -> None:
        barcode = """\
rro??
?g
?g???
??r?????
??g?
??
yy?v?o
???v
b?g??
?y??v?or
????r?o
??
?????
?r??v?r""".replace("\n", "")
        self.assertEqual(min_instructions(barcode), 16)


if __name__ == "__main__":
    unittest.main()
