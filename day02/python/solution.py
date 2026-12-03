import sys
from collections import Counter

from dev.turbobasic.aoc.advent_day import AdventDay


class Robot:
    WAYPOINTS = "roygbv"  # cspell:disable-line

    def __init__(self, program: str) -> None:
        self.program = program
        self.current_position = 0

    def run_program(self) -> int:
        for instruction in self.program:
            self._run_step(instruction)
        return self.current_position

    def _run_step(self, instruction: str) -> None:
        self.current_position += self._move_length(instruction)

    def _move_length(self, instruction: str) -> int:
        current_index = self.current_position % len(self.WAYPOINTS)
        target_index = self._waypoint_index(instruction)
        return (target_index - current_index - 1) % len(self.WAYPOINTS) + 1

    @classmethod
    def _waypoint_index(cls, waypoint: str) -> int:
        try:
            return cls.WAYPOINTS.index(waypoint)
        except ValueError as error:
            raise ValueError(
                f'Waypoint "{waypoint}" not in "{cls.WAYPOINTS}"'
            ) from error


class MaxDistanceRobot(Robot):
    def __init__(self, program: str) -> None:
        super().__init__(program)
        self.instruction_counts = Counter(program)

    def run_program(self) -> int:
        remaining_instructions = self.instruction_counts.copy()

        while remaining_instructions:
            next_instruction = max(
                remaining_instructions,
                key=self._move_length,
            )
            self._run_step(next_instruction)
            remaining_instructions[next_instruction] -= 1
            if remaining_instructions[next_instruction] == 0:
                del remaining_instructions[next_instruction]

        return self.current_position


def main() -> None:
    day = AdventDay(__file__, sys.argv[1:])
    program = "".join(day.input_lines)

    print(f"answer 1: {Robot(program).run_program()}")
    print(f"answer 2: {MaxDistanceRobot(program).run_program()}")


if __name__ == "__main__":
    main()
