import sys

from dev.turbobasic.aoc.advent_day import AdventDay


def min_instructions(barcode: str) -> int:
    """Smallest period p such that every residue class mod p has one known color."""
    return next(
        period
        for period in range(1, len(barcode) + 1)
        if all(len(set(barcode[i::period]) - {"?"}) <= 1 for i in range(period))
    )


def main() -> None:
    day = AdventDay(__file__, sys.argv[1:])
    print(f"answer 1: {sum(map(min_instructions, day.input_lines))}")
    print(f"answer 2: {min_instructions(''.join(day.input_lines))}")


if __name__ == "__main__":
    main()
