#!/bin/bash
# Offline installer for the Intel (x86_64) build of Herdr.
# Usage:  sh ./install.sh
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
bin="$HOME/.local/bin"
apps="$HOME/Applications"
core_dir="$HOME/.local/share/herdr-core"

say()  { printf '%s\n' "$*"; }
fail() { say "herdr-install: $*" >&2; exit 1; }

[ "$(uname -s)" = Darwin ]  || fail "this package is for macOS only"
[ "$(uname -m)" = x86_64 ]  || fail "this package is for Intel Macs (x86_64), got $(uname -m)"
[ -d "$here/Herdr.app" ]    || fail "Herdr.app is missing next to this script"
[ -f "$here/herdr" ]        || fail "herdr (TUI) is missing next to this script"
[ -d "$here/herdr-core" ]   || fail "herdr-core folder is missing next to this script"

# A DMG downloaded from the web can arrive quarantined. Remove it from our files.
xattr -dr com.apple.quarantine "$here" 2>/dev/null || true

mkdir -p "$bin" "$apps"

say "Installing Herdr.app..."
rm -rf "$apps/Herdr.app"
cp -R "$here/Herdr.app" "$apps/Herdr.app"
plist="$apps/Herdr.app/Contents/Info.plist"
/usr/libexec/PlistBuddy -c "Delete :LSEnvironment" "$plist" 2>/dev/null || true
/usr/libexec/PlistBuddy -c "Add :LSEnvironment dict" "$plist"
/usr/libexec/PlistBuddy -c "Add :LSEnvironment:PATH string $bin:/usr/local/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin" "$plist"
codesign --force --deep --sign - "$apps/Herdr.app" >/dev/null 2>&1 || fail "cannot sign Herdr.app"
ln -sfn "$apps/Herdr.app/Contents/MacOS/Herdr" "$bin/herdr-app"
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$apps/Herdr.app" 2>/dev/null || true

say "Installing herdr (TUI)..."
cp "$here/herdr" "$bin/herdr.new"
chmod 755 "$bin/herdr.new"
mv -f "$bin/herdr.new" "$bin/herdr"

say "Installing herdr-core (hc)..."
if [ -e "$core_dir" ]; then
  say "Existing herdr-core found, keeping it."
else
  mkdir -p "$(dirname "$core_dir")"
  cp -R "$here/herdr-core" "$core_dir"
fi
ln -sfn "$core_dir/current/Contents/MacOS/herdr-core" "$bin/herdr-core"
if ! command -v hc >/dev/null 2>&1 && [ ! -e "$bin/hc" ]; then
  ln -s herdr-core "$bin/hc"
fi

say "Adding $bin to PATH..."
for f in "$HOME/.bash_profile" "$HOME/.bashrc" "$HOME/.zprofile" "$HOME/.zshrc"; do
  [ -e "$f" ] || touch "$f"
  if ! grep -q '\.local/bin' "$f" 2>/dev/null; then
    printf '\n# Herdr tools\nexport PATH="$HOME/.local/bin:$PATH"\n' >> "$f"
  fi
done

echo
"$apps/Herdr.app/Contents/MacOS/Herdr" --version
"$bin/herdr" --version
"$bin/hc" --version
echo
say "Done. Open Herdr from ~/Applications or run: herdr-app"
say "If macOS blocks the app, run: xattr -dr com.apple.quarantine ~/Applications/Herdr.app"
