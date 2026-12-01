#!/usr/bin/env bash
# Copy the Runa reference into the runa-language skill: the language pages of rollrook.com and runa-cc's
# docs on the syntax, cookbooks, diagnostics and the outline, from checkouts beside this one (or ROLLROOK_SITE_DIR,
# RUNA_CC_DIR).
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
site_dir="${ROLLROOK_SITE_DIR:-$root/../rollrook-site}"
runa_cc_dir="${RUNA_CC_DIR:-$root/../runa-cc}"
dest="$root/skills/runa-language/references"
rm -rf "$dest"
mkdir -p "$dest"
cp "$site_dir"/web/content/runa/*.md "$dest/"
for page in python-syntax grammar modules diagnostics outline language-notes; do
  cp "$runa_cc_dir/docs/$page.md" "$dest/runa-cc-$page.md"
done
echo "copied $(ls "$dest" | wc -l | tr -d ' ') pages into $dest"
