#!/usr/bin/env bash
#
# Run this day's available language tests.
#
# Usage:
#   ./test.sh
#
# cspell:ignore PYTHONPATH Sdeps
# Example:
#   just test
#

set -euo pipefail

main() {
  local day_dir repo_root
  day_dir="$PWD"
  repo_root="$(cd "$day_dir/.." && pwd)"

  run_groovy_tests
  run_python_tests
  run_clojure_tests
  run_rebol_tests
  run_prolog_tests
  run_haskell_tests
}

announce_language_tests() {
  local language="$1"
  printf '\n\033[1mRunning %s tests\033[0m\n\n' "$language"
}

run_groovy_tests() (
  local solution_file="$day_dir/groovy/solution.groovy"
  local test_file="$day_dir/groovy/solution_test.groovy"
  local temp_dir

  if [[ ! -f "$solution_file" ]]; then
    if [[ -f "$test_file" ]]; then
      printf 'Missing Groovy solution: %s\n' "$solution_file" >&2
      return 1
    fi
    return 0
  fi

  temp_dir="$(mktemp -d)"
  trap 'rm -rf -- "$temp_dir"' EXIT
  mise exec -- groovyc -d "$temp_dir" "$repo_root/shared/groovy/dev/turbobasic/aoc/AdventDay.groovy"
  mise exec -- groovyc -cp "$temp_dir" -d "$temp_dir" "$solution_file"

  if [[ -f "$test_file" ]]; then
    announce_language_tests "Groovy"
    mise exec -- groovy -cp "$temp_dir" "$test_file"
  fi
)

run_python_tests() {
  if [[ -d "$day_dir/python" ]] && compgen -G "$day_dir/python/test_*.py" > /dev/null; then
    announce_language_tests "Python"
    PYTHONPATH="$repo_root/shared/python" mise exec -- uv run --no-project \
      python -m unittest discover -s "$day_dir/python" -p 'test_*.py'
  fi
}

run_clojure_tests() {
  local day_name="${day_dir##*/}"

  if [[ -f "$day_dir/clojure/solution_test.clj" ]]; then
    announce_language_tests "Clojure"
    (
      cd "$repo_root"
      mise exec -- clojure -Sdeps "{:paths [\"shared/clojure\" \"$day_name/clojure\"]}" -M -e \
        "(require 'solution-test) (let [result (clojure.test/run-tests 'solution-test)] (when (pos? (+ (:fail result) (:error result))) (System/exit 1)))"
    )
  fi
}

run_rebol_tests() {
  if [[ -f "$day_dir/rebol/solution_test.r3" ]]; then
    announce_language_tests "Rebol"
    (cd "$day_dir/rebol" && mise exec -- rebol3 solution_test.r3)
  fi
}

run_prolog_tests() {
  if [[ -f "$day_dir/prolog/solution_test.pl" ]]; then
    announce_language_tests "Prolog"
    (cd "$day_dir" && swipl -g run_tests -t halt prolog/solution_test.pl)
  fi
}

run_haskell_tests() {
  if [[ -f "$day_dir/haskell/SolutionTest.hs" ]]; then
    announce_language_tests "Haskell"
    (cd "$day_dir/haskell" && mise exec -- runghc -i. -i"$repo_root/shared/haskell" SolutionTest.hs)
  fi
}

main "$@"
