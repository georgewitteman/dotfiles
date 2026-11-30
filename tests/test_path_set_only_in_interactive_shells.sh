#!/bin/sh
# run only wraps env -i, so set -e being off in it doesn't matter.
# shellcheck disable=SC2310

. "tests/setup.sh"

# env -i starts the shell with an empty environment, apart from the variables
# listed.
run() {
  env -i PATH="/usr/bin:/bin" HOME="$HOME" "$@" </dev/null
}

if ! command -v zsh >/dev/null; then
  exit 0
fi

# -i flag not passed
if run zsh -c "echo-run true >/dev/null 2>&1"; then
  # $PATH should expand in the inner shell.
  # shellcheck disable=SC2016
  found="$(run zsh -c 'echo "echo-run=$(command -v echo-run) PATH=$PATH"')"
  fail "zsh wasn't expecting to be able to run echo-run at this stage: ${found}"
fi

# -i flag passed
if ! run zsh -ic "echo-run true >/dev/null 2>&1"; then
  # $PATH should expand in the inner shell.
  # shellcheck disable=SC2016
  found="$(run zsh -ic 'echo "PATH=$PATH"' 2>/dev/null)"
  fail "zsh -i couldn't run echo-run: ${found}"
fi
