#!/usr/bin/env bash
# Thin wrapper: the real script is scripts/publish.sh in learning-tools.
#
# The web server (NgarumaVTC/nixos, hosts/mkuu2/web.nix) fetches only this repository and
# runs `scripts/publish.sh site build/www` here. So without a learning-tools checkout next to
# NgarumaVTC/ (or in $TOOLS) this fetches a shallow copy into build/learning-tools and keeps
# it up to date. Everything else is the same as calling learning-tools directly.
set -euo pipefail
top=$(git rev-parse --show-toplevel)
tools=${TOOLS:-$top/../../learning-tools}
if [[ ! -f $tools/scripts/publish.sh ]]; then
  tools=$top/build/learning-tools
  if [[ -d $tools/.git ]]; then
    git -C "$tools" fetch --quiet --depth 1 origin main
    git -C "$tools" reset --quiet --hard FETCH_HEAD
  else
    mkdir -p "$top/build"
    git clone --quiet --depth 1 https://github.com/aramge/learning-tools "$tools"
  fi
fi
exec "$tools/scripts/publish.sh" "$@"
