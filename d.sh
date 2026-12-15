set -e
mkdir -p ~/mair/public/endorse && cd ~/mair
R=https://raw.githubusercontent.com/stcastro25
for f in index.html sw.js manifest.webmanifest icon-192.png icon-512.png; do curl -fsSL "$R/equipment-audit/main/$f?$RANDOM" -o public/$f; done
curl -fsSL "$R/biomed-endorsement/main/index.html?$RANDOM" -o public/endorse/index.html
echo '{"hosting":{"public":"public","headers":[{"source":"**","headers":[{"key":"Cache-Control","value":"no-cache"}]}]}}' > firebase.json
ls -la public public/endorse
firebase deploy --only hosting --project mair-equipment-audit --non-interactive
