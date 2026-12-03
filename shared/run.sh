#!/usr/bin/env bash
#
# Run this day's solution from its day directory.
#
# Usage:
#   ./run.sh [LANGUAGE] [INPUT]
#
# Options:
#   LANGUAGE   Solution language, or "default" for the first alphabetically named subdirectory.
#   INPUT      Override the default input path.
#
# cspell:ignore PYTHONPATH Sdeps ihaskell
# Example:
#   just day 1 clojure
#

set -euo pipefail

main() {
  local language

  if (($# > 0)); then
    language="$1"
    shift
  fi

  if [[ -z "$language" || "$language" == "default" ]]; then
    language="$(default_language)"
  fi

  run_solution "$language" "$@"
}

default_language() {
  local language
  language="$(find . -mindepth 1 -maxdepth 1 -type d -print | LC_ALL=C sort | sed -n '1p')"
  language="${language#./}"

  if [[ -z "$language" ]]; then
    printf 'No language directories found in %s\n' "$PWD" >&2
    return 1
  fi

  printf '%s\n' "$language"
}

run_solution() {
  local language="$1"
  shift

  case "$language" in
    clojure)
      require_language "$language" clojure/solution.clj
      mise exec -- clojure -Sdeps '{:paths ["clojure" "../shared/clojure"]}' -M --main solution "$@"
      ;;
    groovy)
      require_language "$language" groovy/solution.groovy
      mise exec -- groovy --classpath ../shared/groovy groovy/solution.groovy "$@"
      ;;
    haskell)
      require_language "$language" haskell/Solution.hs
      mise exec -- runghc -ihaskell -i../shared/haskell haskell/Solution.hs "$@"
      ;;
    prolog)
      require_language "$language" prolog/solution.pl
      swipl prolog/solution.pl "$@"
      ;;
    python)
      require_language "$language" python/solution.py
      PYTHONPATH=../shared/python mise exec -- uv run --no-project python python/solution.py "$@"
      ;;
    rebol)
      require_language "$language" rebol/solution.r3
      mise exec -- rebol3 rebol/solution.r3 "$@"
      ;;
    *)
      printf 'Invalid language: %s\n' "$language" >&2
      exit 2
      ;;
  esac
}

require_language() {
  local language="$1"
  local source="$2"
  require_source "$language" "$source"
  announce_language "$language"
}

announce_language() {
  local language="$1"
  printf '\n\033[1mRunning %s code\033[0m\n\n' "$language"
}

require_source() {
  local language="$1"
  local source="$2"

  if [[ ! -f "$source" ]]; then
    printf 'Missing source code for %s: %s\n' "$language" "$source" >&2
    exit 1
  fi
}

main "$@"
