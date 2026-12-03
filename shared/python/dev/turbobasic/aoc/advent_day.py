import re
from collections.abc import Sequence
from pathlib import Path


class AdventDay:
    def __init__(self, solution_file: str | Path, args: Sequence[str] = ()) -> None:
        script_dir = Path(solution_file).resolve().parent
        self.day_dir = script_dir.parent

        match = re.fullmatch(r"day(\d+)", self.day_dir.name)
        if match is None:
            raise ValueError(f"Not a day directory: {self.day_dir.name}")
        self.number = int(match.group(1))

        input_file_name = args[0] if args else "inputs.txt"
        input_path = Path(input_file_name)
        if not input_path.is_absolute():
            input_path = self.day_dir / input_path

        self.input_file = input_path.resolve()
        self.input_lines = self.input_file.read_text(encoding="utf-8").splitlines()
