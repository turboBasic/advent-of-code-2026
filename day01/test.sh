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
  day_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  repo_root="$(cd "$day_dir/.." && pwd)"

  run_groovy_tests "$day_dir" "$repo_root"
  run_python_tests "$day_dir" "$repo_root"
  run_clojure_tests "$day_dir" "$repo_root"
  run_rebol_tests "$day_dir"
}

run_groovy_tests() (
  local day_dir="$1"
  local repo_root="$2"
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
    mise exec -- groovy -cp "$temp_dir" "$test_file"
  fi
)

run_python_tests() {
  local day_dir="$1"
  local repo_root="$2"

  if [[ -d "$day_dir/python" ]] && compgen -G "$day_dir/python/test_*.py" > /dev/null; then
    PYTHONPATH="$repo_root/shared/python" mise exec -- uv run --no-project \
      python -m unittest discover -s "$day_dir/python" -p 'test_*.py'
  fi
}

run_clojure_tests() {
  local day_dir="$1"
  local repo_root="$2"
  local day_name="${day_dir##*/}"

  if [[ -f "$day_dir/clojure/solution_test.clj" ]]; then
    (
      cd "$repo_root"
      mise exec -- clojure -Sdeps "{:paths [\"shared/clojure\" \"$day_name/clojure\"]}" -M -e \
        "(require 'solution-test) (let [result (clojure.test/run-tests 'solution-test)] (when (pos? (+ (:fail result) (:error result))) (System/exit 1)))"
    )
  fi
}

run_rebol_tests() {
  local day_dir="$1"

  if [[ -f "$day_dir/rebol/solution_test.r3" ]]; then
    (cd "$day_dir/rebol" && mise exec -- rebol3 solution_test.r3)
  fi
}

main "$@"
