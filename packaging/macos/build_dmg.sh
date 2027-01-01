#!/usr/bin/env bash
# Builds dist/Deep-Live-Cam.dmg for personal use. Run on the Mac itself:
#
#   ./packaging/macos/build_dmg.sh
#
# Needs macOS 14+, the Xcode Command Line Tools, Python and ffmpeg:
#
#   xcode-select --install
#   brew install python@3.14 ffmpeg     (Intel Macs: python@3.13)
#
# Set PYTHON=/path/to/python3 to choose a specific interpreter.
# The app is not notarized, and it uses Homebrew's ffmpeg rather than its own.
set -euo pipefail

die() { echo "error: $*" >&2; exit 1; }

[ "$(uname -s)" = "Darwin" ] || die "this script only works on macOS."
[ "$(sw_vers -productVersion | cut -d. -f1)" -ge 14 ] || die "macOS 14 or later is required."
xcode-select -p >/dev/null 2>&1 || die "run: xcode-select --install"
export PATH="$PATH:/opt/homebrew/bin:/usr/local/bin"
for tool in ffmpeg ffprobe; do
    command -v "$tool" >/dev/null || die "$tool not found. Run: brew install ffmpeg"
done

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT"
ARCH="$(uname -m)"
BUILD="$ROOT/build/macos"
APP="$ROOT/dist/Deep-Live-Cam.app"
DMG="$ROOT/dist/Deep-Live-Cam.dmg"
MODELS="$HOME/Library/Application Support/Deep-Live-Cam/models"

# The pinned onnxruntime for Intel Macs has no Python 3.14 build.
if [ "$ARCH" = "arm64" ]; then MAX_MINOR=14; else MAX_MINOR=13; fi
PYTHON="${PYTHON:-}"
if [ -z "$PYTHON" ]; then
    for minor in 14 13 12 11; do
        [ "$minor" -le "$MAX_MINOR" ] || continue
        if command -v "python3.$minor" >/dev/null; then
            PYTHON="python3.$minor"
            break
        fi
    done
fi
[ -n "$PYTHON" ] || die "no suitable Python found. Run: brew install python@3.$MAX_MINOR"
"$PYTHON" - "$ARCH" "$MAX_MINOR" <<'PY' || die "$PYTHON must be Python 3.11 to 3.$MAX_MINOR for $ARCH."
import platform, sys
ok = (3, 11) <= sys.version_info[:2] <= (3, int(sys.argv[2]))
sys.exit(not (ok and platform.machine() == sys.argv[1]))
PY

echo "==> Installing dependencies with $PYTHON"
"$PYTHON" -m venv --clear "$BUILD/venv"
PY="$BUILD/venv/bin/python"
"$PY" -m pip install --upgrade pip
"$PY" -m pip install -r requirements.txt "pyinstaller>=6.22,<7"

echo "==> Preparing models in $MODELS"
mkdir -p "$MODELS"
for model in models/*.onnx; do
    [ -f "$model" ] || continue
    [ -e "$MODELS/$(basename "$model")" ] || cp "$model" "$MODELS/"
done
"$PY" - "$MODELS" <<'PY' || die "model download failed. Run this script again to resume."
import sys
from modules.model_downloader import ensure_insightface_pack, ensure_model, is_present

models = sys.argv[1]
swapper = any(
    is_present(name, models)
    for name in ("inswapper_128.onnx", "inswapper_128_fp16.onnx")
) or ensure_model("inswapper_128.onnx", dest_dir=models)
sys.exit(not (swapper and ensure_insightface_pack()))
PY

echo "==> Building the app"
"$PY" -m PyInstaller --noconfirm --clean \
    --distpath "$ROOT/dist" --workpath "$BUILD/work" \
    packaging/macos/Deep-Live-Cam.spec

echo "==> Checking the app"
codesign --verify --deep --strict "$APP"
# Loads the app's main modules, then exits without opening a window.
"$APP/Contents/MacOS/Deep-Live-Cam" --version

echo "==> Creating the disk image"
STAGING="$BUILD/dmg"
rm -rf "$STAGING"
mkdir -p "$STAGING"
ditto "$APP" "$STAGING/Deep-Live-Cam.app"
ln -s /Applications "$STAGING/Applications"
hdiutil create -volname "Deep-Live-Cam" -srcfolder "$STAGING" -ov -format UDZO "$DMG"
rm -rf "$STAGING"

echo "Done: $DMG"
