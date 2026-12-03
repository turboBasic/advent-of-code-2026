# cspell:ignore obbvb roygbv vbgyor rybryb vrvbvg groovyyoyo
# cspell:ignore roygbvroygbvroygbv
import unittest

from solution import MaxDistanceRobot, Robot


class RobotTests(unittest.TestCase):
    def test_part_one_examples(self) -> None:
        examples = (
            ("obbvb", 16),
            ("roygbv", 11),
            ("vbgyor", 30),
            ("vvvvvv", 35),
        )
        for program, expected_distance in examples:
            with self.subTest(program=program):
                self.assertEqual(Robot(program).run_program(), expected_distance)

    def test_part_two_examples(self) -> None:
        examples = (
            ("rybryb", 32),
            ("vrvbvg", 33),
            ("groovyyoyo", 55),
            ("roygbvroygbvroygbv", 103),
        )
        for program, expected_distance in examples:
            with self.subTest(program=program):
                self.assertEqual(
                    MaxDistanceRobot(program).run_program(),
                    expected_distance,
                )


if __name__ == "__main__":
    unittest.main()
