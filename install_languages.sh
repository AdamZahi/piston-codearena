#!/bin/bash

set -e  # stop on first error

API="http://localhost:2000/api/v2/packages"

echo "Waiting for Piston API to be ready..."
until curl -s http://localhost:2000/api/v2/runtimes > /dev/null; do
  sleep 2
done
echo "Piston is up!"

install() {
  LANG=$1
  VER=$2
  echo ""
  echo ">>> Installing $LANG $VER ..."
  RESULT=$(curl -s -X POST "$API" \
    -H "Content-Type: application/json" \
    -d "{\"language\":\"$LANG\",\"version\":\"$VER\"}" \
    --max-time 300)
  echo "$RESULT"
  sleep 2
}

# Add every language your team uses
install python     3.12.0
install node       20.11.1
install java       15.0.2
install go         1.16.2
install gcc        10.2.0
install rust       1.50.0
install typescript 5.0.3
install php        8.2.3
install ruby       3.0.1
install kotlin     1.8.20

echo ""
echo "=== Installed runtimes ==="
curl -s http://localhost:2000/api/v2/runtimes | python3 -m json.tool
echo ""
echo "All done! Piston is ready at http://localhost:2000"
