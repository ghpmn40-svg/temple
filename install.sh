#!/usr/bin/env bash
set -e
REPO="https://raw.githubusercontent.com/ghpmn40-svg/temple/main"
DIR="/var/lib/pasarguard/tmp"
mkdir -p "$DIR"
curl -fsSL "$REPO/index.html" -o "$DIR/index.html"
curl -fsSL "$REPO/spiderman-film.mp4" -o "$DIR/spiderman-film.mp4"
cp "$DIR/index.html" "$DIR/aslii.html" 2>/dev/null || true
# install into pasarguard template + statics if present
for d in /var/lib/pasarguard/templates/subscription /opt/pasarguard/templates/subscription; do
  [ -d "$d" ] && cp "$DIR/index.html" "$d/index.html" || true
done
for d in /var/lib/pasarguard/statics /opt/pasarguard/statics; do
  [ -d "$d" ] && cp "$DIR/spiderman-film.mp4" "$d/spiderman-film.mp4" || true
done
echo "temple installed in $DIR"
