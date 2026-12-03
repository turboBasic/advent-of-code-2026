#!/usr/bin/env bash
#
# Launch HLS with the repository's mise-managed GHC libraries.
#
# Usage:
#   ./.vscode/hls-wrapper.sh [HLS arguments]
#
# Options:
#   Forwards all arguments to HLS.
#
# Example:
#   ./.vscode/hls-wrapper.sh --lsp
#

set -euo pipefail

main() {
  # # A GUI-launched VS Code does not have mise on PATH.
  # export PATH="$HOME/.local/bin:$PATH"
  # mise env rather than mise exec: exec drops DYLD_LIBRARY_PATH before HLS starts.
  eval "$(mise env -s bash)"
  configure_dynamic_library_path "$(ghc --print-libdir)"
  exec haskell-language-server-wrapper "$@"
}

# The prebuilt HLS binary cannot find GHC's shared libraries when GHC lives in mise's directory.
configure_dynamic_library_path() {
  local ghc_libdir="$1"
  local ghc_shared_libdir

  case "$(uname -s)" in
    Darwin) ghc_shared_libdir="$(find "$ghc_libdir" -maxdepth 1 -type d -name '*-osx-ghc-*' -print -quit)" ;;
    Linux) ghc_shared_libdir="$(find "$ghc_libdir" -maxdepth 1 -type d -name '*-linux-ghc-*' -print -quit)" ;;
    *) return 0 ;;
  esac

  if [[ -z "$ghc_shared_libdir" ]]; then
    printf 'Could not find GHC shared-library directory under %s\n' "$ghc_libdir" >&2
    return 1
  fi

  if [[ "$(uname -s)" == "Darwin" ]]; then
    export DYLD_LIBRARY_PATH="$ghc_shared_libdir${DYLD_LIBRARY_PATH:+:$DYLD_LIBRARY_PATH}"
  else
    export LD_LIBRARY_PATH="$ghc_shared_libdir${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  fi
}

main "$@"
