#!/bin/sh
set -eu

REPO="zukii4codeee/Wazi-Code-cli"
ASSET="wazicode-linux-arm64.tar.gz"
BASE_URL="https://github.com/$REPO/releases/latest/download"
PREFIX="${WAZI_INSTALL_DIR:-$HOME/.local}"
DEST="$PREFIX/opt/wazicode-cli"
BIN="$PREFIX/bin"

case "$(uname -m)" in
  aarch64|arm64) ;;
  *)
    echo "This release is for Linux ARM64 (aarch64); detected: $(uname -m)" >&2
    exit 1
    ;;
esac

for cmd in curl tar sha256sum readlink; do
  command -v "$cmd" >/dev/null 2>&1 || {
    echo "Missing required command: $cmd" >&2
    exit 1
  }
done

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT HUP INT TERM

echo "Downloading Wazi Code CLI for Linux ARM64..."
curl -fL --retry 3 "$BASE_URL/$ASSET" -o "$tmp/$ASSET"
curl -fL --retry 3 "$BASE_URL/SHA256SUMS" -o "$tmp/SHA256SUMS"
(
  cd "$tmp"
  grep "  $ASSET$" SHA256SUMS | sha256sum -c -
)

mkdir -p "$PREFIX/opt" "$BIN"
rm -rf "$DEST"
tar -xzf "$tmp/$ASSET" -C "$PREFIX/opt"
mv "$PREFIX/opt/wazicode-linux-arm64" "$DEST"
ln -sfn "$DEST/bin/wazicode" "$BIN/wazicode"

echo
echo "Installed Wazi Code CLI to $DEST"
echo "Command: $BIN/wazicode"
case ":$PATH:" in
  *":$BIN:"*) ;;
  *)
    echo "Add this to your shell profile:"
    echo "  export PATH=\"$BIN:\$PATH\""
    ;;
esac
echo "Start with: wazicode"
