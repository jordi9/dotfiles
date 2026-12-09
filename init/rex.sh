#!/bin/sh
# Link Rex's command-line tool into ~/.local/bin.
#
# Rex Beta puts `rex` on the PATH only inside its own terminals. Other shells,
# scripts, and agents find it through this link. "Versions/Current" follows
# Rex's updates, so the link only needs making once.

set -eu

rex_cli="$HOME/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS/rex"
link="$HOME/.local/bin/rex"

if [ ! -x "$rex_cli" ]; then
  echo "Rex's command-line tool is missing: install Rex Beta and open it once, then run this again." >&2
  exit 1
fi

if [ "$link" -ef "$rex_cli" ]; then
  echo "rex is already linked: $link"
  exit 0
fi

mkdir -p "$HOME/.local/bin"
ln -sfn "$rex_cli" "$link"
echo "Linked $link"
