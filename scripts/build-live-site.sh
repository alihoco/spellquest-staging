set -eu
mkdir -p public
cp -R assets core public/
for file in *.html *.css *.js; do
  case "$file" in server.js|account-api.js) continue ;; esac
  sed -e 's@https://spellquest-voice-staging.onrender.com@https://api.spellmaster.co.uk@g' \
      -e 's@https://spellquest-staging.onrender.com@https://spellmaster.co.uk@g' "$file" > "public/$file"
done
