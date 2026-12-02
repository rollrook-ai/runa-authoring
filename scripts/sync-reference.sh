#!/usr/bin/env bash
# Copy the Runa reference into the runa-language skill: the language pages of rollrook.com and runa-cc's
# docs on the syntax, cookbooks, diagnostics and the outline, from checkouts beside this one (or ROLLROOK_SITE_DIR,
# RUNA_CC_DIR).
#
# references/ also holds pages written here by hand (timers.md, rollrook.md), which this leaves alone: it
# records the pages it copies in references/.synced and, on the next sync, removes only those before copying
# again, so a page dropped upstream goes and every other page stays. Without .synced it removes nothing.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
site_dir="${ROLLROOK_SITE_DIR:-$root/../rollrook-site}"
runa_cc_dir="${RUNA_CC_DIR:-$root/../runa-cc}"
dest="$root/skills/runa-language/references"
manifest="$dest/.synced"
mkdir -p "$dest"
if [ -f "$manifest" ]; then
  while IFS= read -r page; do
    [ -n "$page" ] && rm -f "$dest/$page"
  done < "$manifest"
fi
synced=()
for path in "$site_dir"/web/content/runa/*.md; do
  page="$(basename "$path")"
  cp "$path" "$dest/$page"
  synced+=("$page")
done
for doc in python-syntax grammar modules diagnostics outline language-notes; do
  page="runa-cc-$doc.md"
  cp "$runa_cc_dir/docs/$doc.md" "$dest/$page"
  synced+=("$page")
done
printf '%s\n' "${synced[@]}" | sort > "$manifest"
echo "copied ${#synced[@]} pages into $dest; $(ls "$dest" | wc -l | tr -d ' ') pages there in all"
