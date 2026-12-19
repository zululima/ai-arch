#!/bin/sh
# SPDX-License-Identifier: AGPL-3.0-or-later
# Draws the repository's link card (1280x640) and README banner (1280x400, rendered at twice
# that) as SVG, then renders each to PNG with rsvg-convert: sh make-images.sh, run in this folder.
set -e
FONT="Noto Sans"
NAME="steam-friends-at-login"

# The library window with a grid of game tiles, and the friends list beside it.
windows() { # x y width height
  x=$1 y=$2 w=$3 h=$4
  lw=$((w * 70 / 100)) fw=$((w * 26 / 100)) fx=$((x + w - w * 26 / 100)) bar=$((h / 9))
  printf '<rect x="%d" y="%d" width="%d" height="%d" rx="10" fill="#1b2838" stroke="#66c0f4" stroke-opacity="0.5" stroke-width="2"/>\n' "$x" "$y" "$lw" "$h"
  printf '<text x="%d" y="%d" font-family="%s" font-weight="700" font-size="%d" fill="#c7d5e0">Library</text>\n' $((x + bar / 2)) $((y + bar * 3 / 4)) "$FONT" $((bar * 3 / 5))
  tw=$(((lw - bar) / 4 - bar / 3)) th=$(((h - bar * 2) / 2 - bar / 3))
  for row in 0 1; do
    for col in 0 1 2 3; do
      printf '<rect x="%d" y="%d" width="%d" height="%d" rx="6" fill="#2a475e"/>\n' \
        $((x + bar / 2 + col * (tw + bar / 3))) $((y + bar * 3 / 2 + row * (th + bar / 3))) "$tw" "$th"
    done
  done
  printf '<rect x="%d" y="%d" width="%d" height="%d" rx="10" fill="#1b2838" stroke="#66c0f4" stroke-opacity="0.5" stroke-width="2"/>\n' "$fx" "$y" "$fw" "$h"
  printf '<text x="%d" y="%d" font-family="%s" font-weight="700" font-size="%d" fill="#c7d5e0">Friends</text>\n' $((fx + bar / 2)) $((y + bar * 3 / 4)) "$FONT" $((bar * 3 / 5))
  for i in 0 1 2 3; do
    cy=$((y + bar * 2 + i * (h - bar * 3) / 4)) r=$((bar / 3))
    color="#57cbde"; [ "$i" -ge 2 ] && color="#898989"
    printf '<circle cx="%d" cy="%d" r="%d" fill="%s"/>\n' $((fx + bar / 2 + r)) "$cy" "$r" "$color"
    printf '<rect x="%d" y="%d" width="%d" height="%d" rx="4" fill="%s" fill-opacity="0.6"/>\n' \
      $((fx + bar / 2 + r * 3)) $((cy - r / 3)) $((fw - bar - r * 3)) $((r * 2 / 3)) "$color"
  done
}

card() { # width height title-size line-size text-x text-y windows-args lines...
  w=$1 h=$2 ts=$3 ls=$4 tx=$5 ty=$6 win=$7
  shift 7
  printf '<svg xmlns="http://www.w3.org/2000/svg" width="%d" height="%d" viewBox="0 0 %d %d">\n' "$w" "$h" "$w" "$h"
  printf '<defs><linearGradient id="bg" x1="0" y1="0" x2="1" y2="1">\n'
  printf '<stop offset="0" stop-color="#0b141e"/><stop offset="0.6" stop-color="#16263a"/><stop offset="1" stop-color="#1f4a6e"/>\n'
  printf '</linearGradient></defs>\n<rect width="%d" height="%d" fill="url(#bg)"/>\n' "$w" "$h"
  # shellcheck disable=SC2086
  windows $win
  printf '<text x="%d" y="%d" font-family="%s" font-weight="700" font-size="%d" fill="#ffffff">%s</text>\n' "$tx" "$ty" "$FONT" "$ts" "$NAME"
  i=0
  for line in "$@"; do
    printf '<text x="%d" y="%d" font-family="%s" font-size="%d" fill="#c7d5e0">%s</text>\n' \
      $((tx + 3)) $((ty + ls * (17 + 14 * i) / 10)) "$FONT" "$ls" "$line"
    i=$((i + 1))
  done
  printf '</svg>\n'
}

card 1280 640 72 34 80 150 "80 330 1120 250" \
  "Opens Steam's library and friends list every time" "Steam starts on Linux, not only at login" > social-preview.svg
card 1280 400 56 26 70 110 "70 200 1140 160" \
  "Opens Steam's library and friends list every time Steam starts on Linux" > readme-banner.svg
rsvg-convert -z 1 -o social-preview.png social-preview.svg
rsvg-convert -z 2 -o readme-banner.png readme-banner.svg
