#!/bin/bash
# =====================================================
#  Oneness — Pancha Deepam | one-click theme setup
#  - Moves the theme from the Claude workspace to
#    ~/Desktop/Mayur/oil website
#  - Installs the Shopify CLI (if missing)
#  - Starts the live local preview
# =====================================================

set -e

SRC="/Users/admin/Documents/Claude/Projects/website builder"
DEST_PARENT="/Users/admin/Desktop/Mayur"
DEST="$DEST_PARENT/oil website"

cd /  # ensure we're not sitting inside a folder we're about to move

echo ""
echo "================================================"
echo "   Oneness Pancha Deepam — theme setup"
echo "================================================"
echo ""

# ---------------------------------------------------------
# 1. Move the theme files
# ---------------------------------------------------------
echo "[1/3]  Moving theme files…"
echo "       From:  $SRC"
echo "       To:    $DEST"
echo ""

mkdir -p "$DEST_PARENT"

if [ -d "$DEST" ]; then
  echo "       Destination already exists. Merging in latest files."
  # Move everything except this script (which is currently running from $SRC)
  rsync -a --exclude 'setup.command' "$SRC/" "$DEST/"
  # Now move the script itself
  cp "$SRC/setup.command" "$DEST/setup.command" 2>/dev/null || true
  rm -rf "$SRC"
else
  mv "$SRC" "$DEST"
fi

echo "       ✓ Files are now at $DEST"
echo ""

cd "$DEST"

# ---------------------------------------------------------
# 2. Make sure Shopify CLI is installed
# ---------------------------------------------------------
echo "[2/3]  Checking Shopify CLI…"

if ! command -v shopify >/dev/null 2>&1; then
  echo "       Shopify CLI not found. Installing…"

  if ! command -v npm >/dev/null 2>&1; then
    echo ""
    echo "       ✗ Node.js / npm is not installed on this Mac."
    echo "         Install it first by running:"
    echo "             brew install node"
    echo "         Or download from: https://nodejs.org"
    echo ""
    read -n 1 -s -r -p "Press any key to close this window…"
    exit 1
  fi

  npm install -g @shopify/cli @shopify/theme
  echo "       ✓ Shopify CLI installed."
else
  echo "       ✓ Shopify CLI already installed."
fi
echo ""

# ---------------------------------------------------------
# 3. Start the dev preview
# ---------------------------------------------------------
echo "[3/3]  Starting the live preview."
echo ""
echo "       Enter your Shopify store URL when prompted."
echo "       Example:  oneness-pancha.myshopify.com"
echo "       (You only need the part before AND including .myshopify.com)"
echo ""

read -p "       Your store URL: " STORE

if [ -z "$STORE" ]; then
  echo ""
  echo "       No store URL entered. You can start the preview later by running:"
  echo ""
  echo "           cd \"$DEST\""
  echo "           shopify theme dev --store YOUR-STORE.myshopify.com"
  echo ""
  read -n 1 -s -r -p "Press any key to close this window…"
  exit 0
fi

echo ""
echo "       Launching the Shopify dev server…"
echo "       A browser tab will open for you to log into Shopify."
echo "       After login, your live preview will be at:"
echo "           http://127.0.0.1:9292"
echo ""
echo "       Edit any file in:"
echo "           $DEST"
echo "       and the preview will hot-reload automatically."
echo ""
echo "       Press Ctrl+C in this window to stop the preview."
echo ""

shopify theme dev --store "$STORE"
