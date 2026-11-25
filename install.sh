#!/usr/bin/env bash
#
# Installs m4a2mp3 into ~/.m4a2mp3 and adds it to your PATH.
# Nothing else is needed: ffmpeg is bundled. No Homebrew, no admin password.
#
# Run (or rerun to update):
#   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/onyourmarks-agency/oym-convert-m4a-mp3/main/install.sh)"

set -euo pipefail

REPO_TARBALL="${REPO_TARBALL:-https://github.com/onyourmarks-agency/oym-convert-m4a-mp3/archive/refs/heads/main.tar.gz}"
INSTALL_DIR="${M4A2MP3_HOME:-$HOME/.m4a2mp3}"
PATH_LINE='export PATH="$HOME/.m4a2mp3/bin:$PATH"'

say()  { printf '\033[1m==>\033[0m %s\n' "$*"; }
fail() { printf '\033[31mError:\033[0m %s\n' "$*" >&2; exit 1; }

[ "$(uname -s)" = "Darwin" ] || fail "this installer is for macOS only."

ARCH="$(uname -m)"
case "$ARCH" in
  arm64|x86_64) ;;
  *) fail "unsupported architecture: $ARCH" ;;
esac

TMP="$(mktemp -d -t m4a2mp3-install)"
trap 'rm -rf "$TMP"' EXIT

say "Downloading m4a2mp3 (about 70 MB, includes ffmpeg)..."
if ! curl -fL --progress-bar --retry 3 -o "$TMP/repo.tar.gz" "$REPO_TARBALL"; then
  cat >&2 <<MSG

Download failed. Check your internet connection and try again.

Manual alternative (needs Homebrew, see https://brew.sh):
  brew install ffmpeg
  ffmpeg -i input.m4a -codec:a libmp3lame -q:a 2 output.mp3
MSG
  exit 1
fi

say "Installing into $INSTALL_DIR"
mkdir -p "$TMP/extract"
tar -xzf "$TMP/repo.tar.gz" -C "$TMP/extract" --strip-components=1
[ -f "$TMP/extract/bin/m4a2mp3" ] || fail "download did not contain bin/m4a2mp3 (wrong REPO_TARBALL?)"

rm -rf "${INSTALL_DIR:?}"
mkdir -p "$(dirname "$INSTALL_DIR")"
mv "$TMP/extract" "$INSTALL_DIR"

chmod +x "$INSTALL_DIR/bin/m4a2mp3" "$INSTALL_DIR"/vendor/ffmpeg-* 2>/dev/null || true
xattr -dr com.apple.quarantine "$INSTALL_DIR" 2>/dev/null || true

# Add to PATH for zsh (macOS default) and bash if that profile exists.
for profile in "$HOME/.zprofile" "$HOME/.bash_profile"; do
  if [ "$profile" = "$HOME/.zprofile" ] || [ -f "$profile" ]; then
    if ! grep -qsF '.m4a2mp3/bin' "$profile"; then
      printf '\n# m4a2mp3\n%s\n' "$PATH_LINE" >> "$profile"
    fi
  fi
done
export PATH="$INSTALL_DIR/bin:$PATH"

say "Checking the bundled ffmpeg..."
FF="$INSTALL_DIR/vendor/ffmpeg-$ARCH"
[ -x "$FF" ] || fail "bundled ffmpeg for $ARCH is missing."
"$FF" -hide_banner -encoders 2>/dev/null | grep -q libmp3lame || fail "bundled ffmpeg has no MP3 encoder."
"$INSTALL_DIR/bin/m4a2mp3" --version >/dev/null || fail "m4a2mp3 does not run."

printf '\n\033[32mDone.\033[0m Open a NEW Terminal window, then convert a file with:\n\n'
printf '  m4a2mp3 yourfile.m4a\n\n'
printf 'More options:  m4a2mp3 --help\n'
