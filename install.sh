#!/usr/bin/env bash
# Installs pay-now-qr into Typst's @local namespace so it can be imported as
#   #import "@local/pay-now-qr:0.1.0": paynow-payload
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/sithuaung/pay-now-qr/main/install.sh | bash
#
# Or, with a specific version / ref:
#   PNQ_VERSION=0.1.0 PNQ_REF=main bash install.sh

set -euo pipefail

VERSION="${PNQ_VERSION:-0.1.0}"
REF="${PNQ_REF:-main}"
BASE="https://raw.githubusercontent.com/sithuaung/pay-now-qr/${REF}"

case "$(uname -s)" in
  Darwin)
    DEST="$HOME/Library/Application Support/typst/packages/local/pay-now-qr/$VERSION"
    ;;
  Linux)
    DEST="${XDG_DATA_HOME:-$HOME/.local/share}/typst/packages/local/pay-now-qr/$VERSION"
    ;;
  MINGW*|MSYS*|CYGWIN*)
    DEST="${APPDATA:-$HOME/AppData/Roaming}/typst/packages/local/pay-now-qr/$VERSION"
    ;;
  *)
    echo "Unsupported OS: $(uname -s)" >&2
    exit 1
    ;;
esac

mkdir -p "$DEST"

for f in typst.toml lib.typ paynowqr.wasm README.md LICENSE; do
  echo "fetching $f"
  curl -fsSL "$BASE/$f" -o "$DEST/$f"
done

echo
echo "Installed pay-now-qr:$VERSION"
echo "  -> $DEST"
echo
echo "Use it in your Typst document:"
echo "  #import \"@local/pay-now-qr:$VERSION\": paynow-payload"
