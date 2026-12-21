#!/usr/bin/env bash
# Install zed-compare-view: link the script and add the Zed tasks and keybindings.
# Existing Zed config files are never overwritten. Merge them by hand if they exist.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bin_dir="${BIN_DIR:-$HOME/.local/bin}"
zed_dir="${ZED_CONFIG_DIR:-$HOME/.config/zed}"

mkdir -p "$bin_dir" "$zed_dir"
chmod +x "$here/bin/zed-compare-view"
ln -sf "$here/bin/zed-compare-view" "$bin_dir/zed-compare-view"
echo "Linked $bin_dir/zed-compare-view"

case ":$PATH:" in
  *":$bin_dir:"*) ;;
  *) echo "WARNING: $bin_dir is not on PATH. Add it, or Zed tasks cannot find the script." ;;
esac

for f in tasks.json keymap.json; do
  if [[ -e "$zed_dir/$f" ]]; then
    echo "SKIPPED $zed_dir/$f: file exists. Merge the entries from $here/zed/$f by hand."
  else
    cp "$here/zed/$f" "$zed_dir/$f"
    echo "Created $zed_dir/$f"
  fi
done
