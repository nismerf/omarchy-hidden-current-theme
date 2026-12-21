#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
theme=hidden-current
bin="$HOME/.local/bin/omarchy-launch-screensaver"
dir="$HOME/.local/share/nismerf-savers"
stock=/usr/share/omarchy/bin/omarchy-launch-screensaver
test -x "$stock" || { echo "Stock Omarchy launcher missing" >&2; exit 1; }
if [[ -e "$bin" || -L "$bin" ]]; then
  [[ -L "$bin" && $(readlink "$bin") == "$dir/launcher" ]] && cmp -s "$dir/launcher" screensaver/launcher || { echo "Existing launcher left unchanged. See README.md." >&2; exit 1; }
fi
if [[ -e "$dir/launcher" || -L "$dir/launcher" ]]; then
  cmp -s "$dir/launcher" screensaver/launcher || { echo "Existing dispatcher differs" >&2; exit 1; }
fi
mkdir -p "$HOME/.local/bin" "$dir"
mkdir "$dir/$theme"
cp -R screensaver/. "$dir/$theme/"
if [[ ! -e "$dir/launcher" ]]; then install -m755 screensaver/launcher "$dir/launcher"; fi
if [[ ! -L "$bin" ]]; then ln -sT "$dir/launcher" "$bin"; fi
echo "Enabled $theme in $dir"
