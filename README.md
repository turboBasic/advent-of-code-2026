# 🎄 Advent of Code 2026 🎄

Solutions in Python, Groovy, Clojure, Haskell, Rebol and Prolog.

## Usage

Run a day's solution with `just day N [LANGUAGE]`; the alphabetically first language directory is the default. For example,
`just day 2 python`. See [Running solutions in AGENTS.md](AGENTS.md#running-solutions) for more details.

## Development

Install the pinned toolchain with `mise install`. Install the local Git hooks with `prek install`.
Run the same checks as CI with `mise run ci`, or run `mise run lint` and `mise run test` individually.

## Links

- [Event home](https://adventofcode.com/2026)
- [About](https://adventofcode.com/2026/about)
- [Leaderboard](https://adventofcode.com/2026/leaderboard)
- [Stats](https://adventofcode.com/2026/stats)
- Puzzle for day N: `https://adventofcode.com/2026/day/N`

## Solutions

- [Day 1 (Clojure)](day01/clojure/solution.clj)
- [Day 1 (Groovy)](day01/groovy/solution.groovy)
- [Day 1 (Rebol)](day01/rebol/solution.r3)
- [Day 2 (Groovy)](day02/groovy/solution.groovy)
- [Day 2 (Python)](day02/python/solution.py)
- [Day 3 (Prolog)](day03/prolog/solution.pl)
- [Day 3 (Rebol)](day03/rebol/solution.r3)
- [Day 4 (Groovy)](day04/groovy/solution.groovy)
- [Day 4 (Python)](day04/python/solution.py)
- [Day 5 (Clojure)](day05/clojure/solution.clj)
- [Day 5 (Python)](day05/python/solution.py)
- [Day 6 (Haskell)](day06/haskell/Solution.hs)

## Layout

- `dayNN/{python,groovy,clojure,haskell,rebol,prolog}/` holds one solution per language.
- Agent instructions live in [AGENTS.md](AGENTS.md).
