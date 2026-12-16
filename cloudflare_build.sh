#!/usr/bin/env bash
set -euo pipefail

FLUTTER_DIR="$HOME/flutter"

if [ ! -d "$FLUTTER_DIR" ]; then
  echo "Installing Flutter SDK (stable)..."
  git clone https://github.com/flutter/flutter.git -b stable --depth 1 "$FLUTTER_DIR"
fi

export PATH="$FLUTTER_DIR/bin:$PATH"

flutter --version
flutter config --enable-web
flutter pub get
flutter build web --release

# Ensure SPA fallback for GoRouter deep links on Cloudflare Pages
if [ -f "web/_redirects" ]; then
  cp web/_redirects build/web/_redirects
fi

echo "Flutter Web build completed: build/web"
