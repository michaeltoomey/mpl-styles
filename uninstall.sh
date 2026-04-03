#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STYLES_DIR="$SCRIPT_DIR/styles"

# Get matplotlib config directory using Python
MPL_CONFIGDIR=$(python3 -c "import matplotlib; print(matplotlib.get_configdir())")
STYLELIB_DIR="$MPL_CONFIGDIR/stylelib"

echo "Removing symlinks from: $STYLELIB_DIR"
echo ""

count=0
for style in "$STYLES_DIR"/*.mplstyle; do
    [ -e "$style" ] || continue
    
    name=$(basename "$style")
    target="$STYLELIB_DIR/$name"
    
    if [ -L "$target" ]; then
        rm "$target"
        echo "  [removed] $name"
        ((count++))
    elif [ -e "$target" ]; then
        echo "  [skip] $name (not a symlink)"
    else
        echo "  [skip] $name (not installed)"
    fi
done

echo ""
echo "Done. Removed $count symlink(s)."
