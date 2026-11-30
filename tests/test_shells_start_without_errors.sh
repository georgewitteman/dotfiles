#!/bin/sh

. "tests/setup.sh"

if ! command -v zsh >/dev/null; then
  exit 0
fi

# Interactive, and interactive login (what terminals usually start).
# -i makes the shell interactive, -l a login shell, and -c runs the command
# after the flags.
for flags in -ic -lic; do
  # env -i starts the shell with an empty environment, apart from the
  # variables listed. 2>&1 >/dev/null keeps only stderr: it goes where stdout
  # was going, into $output, and then stdout is thrown away.
  if ! output="$(env -i PATH="/usr/bin:/bin" HOME="$HOME" zsh "$flags" true 2>&1 >/dev/null)"; then
    fail "zsh ${flags} exited with an error: ${output}"
  fi
  if [ -n "$output" ]; then
    fail "zsh ${flags} printed errors: ${output}"
  fi
done
