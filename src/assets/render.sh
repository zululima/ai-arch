#!/bin/sh
# Renders the README banner at twice its size and the social preview at the
# 1280x640 GitHub recommends, with rsvg-convert from librsvg and Noto Sans.
cd "$(dirname "$0")" || exit 1
rsvg-convert -z 2 readme-banner.svg -o readme-banner.png &&
  rsvg-convert social-preview.svg -o social-preview.png
