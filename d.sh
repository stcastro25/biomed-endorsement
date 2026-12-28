set -e
mkdir -p ~/mair/public/endorse ~/mair/public/hours && cd ~/mair
G(){ curl -fsSL -H "Accept: application/vnd.github.raw" "https://api.github.com/repos/stcastro25/$1/contents/$2" -o "$3"; }
for f in index.html sw.js manifest.webmanifest icon-192.png icon-512.png; do G equipment-audit $f public/$f; done
G biomed-endorsement index.html public/endorse/index.html
G biomed-endorsement hours.html public/hours/index.html
echo '{"firestore":{"rules":"firestore.rules"},"hosting":{"public":"public","headers":[{"source":"**","headers":[{"key":"Cache-Control","value":"no-cache"}]}]}}' > firebase.json
G biomed-endorsement firestore.rules firestore.rules
ls -la public/endorse public/hours; sha256sum public/endorse/index.html public/hours/index.html | cut -c1-16
mkdir -p public/assets; for f in index.html config.js sw.js manifest.webmanifest icon-192.png icon-512.png icon-maskable-512.png apple-touch-icon.png; do G asset-tracker $f public/assets/$f; done
mkdir -p public/hub; G asset-tracker hub.html public/hub/index.html; G asset-tracker mair-theme.js public/hub/theme.js; G asset-tracker hub.webmanifest public/hub/manifest.webmanifest
mkdir -p public/pdf public/tickets public/ppm; G asset-tracker pdf.html public/pdf/index.html; G asset-tracker tickets.html public/tickets/index.html; G asset-tracker ppm.html public/ppm/index.html
sha256sum public/hub/index.html public/pdf/index.html public/tickets/index.html public/ppm/index.html firestore.rules | cut -c1-16
firebase deploy --only hosting,firestore:rules --project mair-equipment-audit --non-interactive
