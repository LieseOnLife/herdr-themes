#!/bin/sh
# Copies themes/*.json into Herdr's themes folder. It replaces only themes it installed
# itself (listed in .herdr-themes-installed there) or identical copies.
set -eu

repo=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)
themes_dir=${HERDR_APP_HOME:-"$HOME/.config/herdr-app"}/themes
manifest=$themes_dir/.herdr-themes-installed

installed_here() { [ -f "$manifest" ] && grep -qxF -- "$1" "$manifest"; }

# Check every destination before copying any.
for src in "$repo"/themes/*.json; do
  name=$(basename -- "$src")
  dest=$themes_dir/$name
  if [ -L "$dest" ] || { [ -e "$dest" ] && [ ! -f "$dest" ]; }; then
    printf 'Refusing to replace a link or non-file: %s\n' "$dest" >&2
    exit 1
  fi
  if [ -e "$dest" ] && ! installed_here "$name" && ! cmp -s -- "$src" "$dest"; then
    printf 'Refusing to replace a theme this script did not install: %s\n' "$dest" >&2
    exit 1
  fi
done

mkdir -p -- "$themes_dir"
for src in "$repo"/themes/*.json; do
  name=$(basename -- "$src")
  cp -- "$src" "$themes_dir/$name"
  installed_here "$name" || printf '%s\n' "$name" >> "$manifest"
  printf 'Installed %s\n' "$themes_dir/$name"
done
