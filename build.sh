#!/bin/bash
# Re-encrypt the password-gated pages from the plaintext copies in _src/ (gitignored).
set -e
cd "$(dirname "$0")"
PW="$(cat "$HOME/.hermes/secrets/isys43203-site-password")"
for f in index.html fieldnote/index.html assets/showcase/explorer.html; do
  npx -y staticrypt "_src/$f" -p "$PW" --short --remember 30 \
    --template-title "ISYS 43203 · Final Exam" \
    --template-instructions "Enter the password provided with the Blackboard submission." \
    --template-color-primary "#C41E3A" --template-color-secondary "#f7f5ef" \
    -d "$(dirname "$f")" >/dev/null
done
for f in index.html fieldnote/index.html assets/showcase/explorer.html; do
  /usr/bin/sed -i '' 's/id="staticrypt-remember"/id="staticrypt-remember" checked/' "$f"
done
echo "encrypted 3 pages"
