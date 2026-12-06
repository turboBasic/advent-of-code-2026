import itertools
import re
import sys
from collections.abc import Callable

from dev.turbobasic.aoc.advent_day import AdventDay

DISPLAY_LIMIT = 10_000  # the screen shows at most four digits


def parse_button(label: str) -> Callable[[int], int]:
    """Turn a button label such as `[*9]` into a function on the displayed value."""
    body = label[1:-1]
    if body == "oct":
        return lambda value: int(f"{value:o}")
    if body == "bksp":
        return lambda value: value // 10
    if replacement := re.fullmatch(r"(\d+)->(\d+)", body):
        old, new = replacement.groups()
        return lambda value: int(str(value).replace(old, new))
    if body[0] == "*":
        return lambda value: value * int(body[1:])
    if body[0] == "/":
        return lambda value: value // int(body[1:])
    return lambda value: int(f"{value}{body}")


def reachable_sum(
    buttons: list[str], presses: int | None = None, limit: int | None = None
) -> int:
    """Sum of the distinct values reachable from 0.

    `presses` caps the number of button presses (None means any number). A press whose
    result is `limit` or more does nothing, so such results are dropped.
    """
    functions = [parse_button(label) for label in buttons]
    seen = {0}
    for _ in range(presses) if presses is not None else itertools.count():
        reached = {function(value) for value in seen for function in functions}
        grown = seen | {value for value in reached if limit is None or value < limit}
        if grown == seen:
            break
        seen = grown
    return sum(seen)


def main() -> None:
    day = AdventDay(__file__, sys.argv[1:])
    buttons = re.findall(r"\[[^\]]+\]", " ".join(day.input_lines))
    print(f"answer 1: {reachable_sum(buttons, presses=3)}")
    print(f"answer 2: {reachable_sum(buttons, limit=DISPLAY_LIMIT)}")


if __name__ == "__main__":
    main()
