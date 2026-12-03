#!/usr/bin/env bash
#
# Run this day's solution from its day directory.
#
# Usage:
#   ./run.sh [LANGUAGE] [INPUT]
#
# Options:
#   LANGUAGE   "groovy" (default), "python", "clojure", or "rebol".
#   INPUT      Override the default input path.
#
# cspell:ignore PYTHONPATH Sdeps
# Example:
#   just day 1 clojure
#

set -euo pipefail

main() {
  local language="groovy"

  if (($# > 0)); then
    language="$1"
    shift
  fi

  case "$language" in
    groovy|python|clojure|rebol) ;;
    *)
      printf 'Invalid language: %s\n' "$language" >&2
      exit 2
      ;;
  esac

  run_solution "$language" "$@"
}

run_solution() {
  local language="$1"
  shift

  if [[ "$language" == "groovy" ]]; then
    mise exec -- groovy --classpath ../shared/groovy groovy/solution.groovy "$@"
  elif [[ "$language" == "python" ]]; then
    PYTHONPATH=../shared/python mise exec -- uv run --no-project python python/solution.py "$@"
  elif [[ "$language" == "rebol" ]]; then
    mise exec -- rebol3 rebol/solution.r3 "$@"
  else
    mise exec -- clojure -Sdeps '{:paths ["clojure" "../shared/clojure"]}' -M --main solution "$@"
  fi
}

main "$@"
