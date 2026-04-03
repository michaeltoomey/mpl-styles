#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STYLES_DIR="$SCRIPT_DIR/styles"

# Get matplotlib config directory using Python
MPL_CONFIGDIR=$(python3 -c "import matplotlib; print(matplotlib.get_configdir())")
STYLELIB_DIR="$MPL_CONFIGDIR/stylelib"

echo "Style source:      $STYLES_DIR"
echo "Matplotlib config: $MPL_CONFIGDIR"
echo "Stylelib:          $STYLELIB_DIR"
echo ""

# Create stylelib directory if it doesn't exist
mkdir -p "$STYLELIB_DIR"

# Symlink all .mplstyle files
count=0
for style in "$STYLES_DIR"/*.mplstyle; do
    [ -e "$style" ] || continue  # skip if no matches
    
    name=$(basename "$style")
    target="$STYLELIB_DIR/$name"
    
    if [ -L "$target" ]; then
        # Symlink exists, check if it points to the right place
        current=$(readlink "$target")
        if [ "$current" = "$style" ]; then
            echo "  [skip] $name (already linked)"
        else
            rm "$target"
            ln -s "$style" "$target"
            echo "  [update] $name"
        fi
    elif [ -e "$target" ]; then
        echo "  [warning] $name exists but is not a symlink, skipping"
    else
        ln -s "$style" "$target"
        echo "  [link] $name"
        ((count++))
    fi
done

echo ""
echo "Done. Linked $count new style(s)."
echo ""
echo "Usage in Python:"
echo "  import matplotlib.pyplot as plt"
echo "  plt.style.use('custom')  # without .mplstyle extension"
