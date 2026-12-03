#!/bin/bash

set -e

LINK_REACT=false
LINK_SOLID=false
TARGET_ROOT=""

while [[ $# -gt 0 ]]; do
  case $1 in
  --react)
    LINK_REACT=true
    shift
    ;;
  --solid)
    LINK_SOLID=true
    shift
    ;;
  *)
    TARGET_ROOT="$1"
    shift
    ;;
  esac
done

if [ -z "$TARGET_ROOT" ]; then
  echo "Usage: $0 <target-project-root> [--react] [--solid]"
  echo "Example: $0 /path/to/your/project"
  echo "Example: $0 /path/to/your/project --solid"
  echo "Example: $0 /path/to/your/project --react"
  echo ""
  echo "This script links RomaTui dev packages into Bun's cache directory."
  echo "@romatui/core, @romatui/keymap, and @romatui/qrcode are always linked."
  echo "Framework packages can be linked with the flags below."
  echo ""
  echo "Options:"
  echo "  --react    Also link @romatui/react and React dependencies"
  echo "  --solid    Also link @romatui/solid and solid-js"
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROMATUI_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
NODE_MODULES_DIR="$TARGET_ROOT/node_modules"

if [ ! -d "$TARGET_ROOT" ]; then
  echo "Error: Target project root directory does not exist: $TARGET_ROOT"
  exit 1
fi

if [ ! -d "$NODE_MODULES_DIR" ]; then
  echo "Error: node_modules directory does not exist: $NODE_MODULES_DIR"
  echo "Please run 'bun install' in the target project first."
  exit 1
fi

if [ ! -d "$NODE_MODULES_DIR/.bun" ]; then
  echo "Error: Bun cache directory not found: $NODE_MODULES_DIR/.bun"
  echo "This script is designed for Bun package manager."
  exit 1
fi

echo "Linking RomaTui dev packages from: $ROMATUI_ROOT"
echo "To Bun cache in: $NODE_MODULES_DIR/.bun"
echo

# Helper function to link a package in Bun cache
link_in_bun_cache() {
  local package_pattern="$1"
  local package_name="$2"
  local source_path="$3"

  local cache_dirs=$(find "$NODE_MODULES_DIR/.bun" -maxdepth 1 -type d -name "$package_pattern" 2>/dev/null)

  if [ -z "$cache_dirs" ]; then
    echo "⚠ Warning: No Bun cache found for $package_name"
    return 0
  fi

  echo "$cache_dirs" | while read -r cache_dir; do
    if [ -n "$cache_dir" ] && [ -d "$cache_dir" ]; then
      local target_dir="$cache_dir/node_modules/$package_name"
      local target_parent=$(dirname "$target_dir")

      # Remove existing directory/symlink
      if [ -e "$target_dir" ] || [ -L "$target_dir" ]; then
        rm -rf "$target_dir"
      fi

      # Create parent directory if needed
      mkdir -p "$target_parent"

      # Create symlink
      ln -s "$source_path" "$target_dir"
      echo "  ✓ Linked $package_name in $(basename "$cache_dir")"
    fi
  done
}

# Always link @romatui/core
echo "Linking @romatui/core..."
link_in_bun_cache "@romatui+core@*" "@romatui/core" "$ROMATUI_ROOT/packages/core"

# Always link @romatui/keymap
echo "Linking @romatui/keymap..."
link_in_bun_cache "@romatui+keymap@*" "@romatui/keymap" "$ROMATUI_ROOT/packages/keymap"

# Always link @romatui/qrcode
echo "Linking @romatui/qrcode..."
link_in_bun_cache "@romatui+qrcode@*" "@romatui/qrcode" "$ROMATUI_ROOT/packages/qrcode"

# Link web-tree-sitter (required by core)
echo "Linking web-tree-sitter..."
if [ -d "$ROMATUI_ROOT/node_modules/web-tree-sitter" ]; then
  link_in_bun_cache "web-tree-sitter@*" "web-tree-sitter" "$ROMATUI_ROOT/node_modules/web-tree-sitter"
elif [ -d "$ROMATUI_ROOT/packages/core/node_modules/web-tree-sitter" ]; then
  link_in_bun_cache "web-tree-sitter@*" "web-tree-sitter" "$ROMATUI_ROOT/packages/core/node_modules/web-tree-sitter"
else
  echo "⚠ Warning: web-tree-sitter not found in RomaTui node_modules"
fi

# Link @romatui/solid if requested
if [ "$LINK_SOLID" = true ]; then
  echo "Linking @romatui/solid..."
  link_in_bun_cache "@romatui+solid@*" "@romatui/solid" "$ROMATUI_ROOT/packages/solid"

  # Deduplicate solid-js: both romatui and the target must use the SAME solid-js
  # instance, otherwise Solid's context system breaks (two runtimes = two registries).
  # The target project's solid-js may be patched, so we keep that copy and point
  # romatui's resolution at it instead of the other way around.
  echo "Deduplicating solid-js..."

  # Find the target project's solid-js in its Bun cache
  TARGET_SOLIDJS=""
  for dir in "$NODE_MODULES_DIR/.bun"/solid-js@*/node_modules/solid-js; do
    if [ -d "$dir" ]; then
      TARGET_SOLIDJS="$dir"
      break
    fi
  done

  if [ -z "$TARGET_SOLIDJS" ]; then
    echo "⚠ Warning: solid-js not found in target project's Bun cache"
  else
    echo "  Using target's solid-js: $TARGET_SOLIDJS"

    # Point framework packages at the target's copy. Keymap's Solid adapter also
    # creates contexts, so it must share the same runtime as the provider.
    for package in solid keymap; do
      ROMATUI_PACKAGE_SOLIDJS="$ROMATUI_ROOT/packages/$package/node_modules/solid-js"
      if [ -e "$ROMATUI_PACKAGE_SOLIDJS" ] || [ -L "$ROMATUI_PACKAGE_SOLIDJS" ]; then
        rm -rf "$ROMATUI_PACKAGE_SOLIDJS"
      fi
      ln -s "$TARGET_SOLIDJS" "$ROMATUI_PACKAGE_SOLIDJS"
      echo "  ✓ Linked packages/$package/node_modules/solid-js -> target's solid-js"
    done

    # Also override the top-level resolution for any other romatui code
    # that might resolve solid-js from the workspace root.
    ROMATUI_ROOT_SOLIDJS="$ROMATUI_ROOT/node_modules/solid-js"
    if [ -e "$ROMATUI_ROOT_SOLIDJS" ] || [ -L "$ROMATUI_ROOT_SOLIDJS" ]; then
      rm -rf "$ROMATUI_ROOT_SOLIDJS"
    fi
    ln -s "$TARGET_SOLIDJS" "$ROMATUI_ROOT_SOLIDJS"
    echo "  ✓ Linked node_modules/solid-js -> target's solid-js"
  fi
fi

# Link @romatui/react if requested
if [ "$LINK_REACT" = true ]; then
  echo "Linking @romatui/react..."
  link_in_bun_cache "@romatui+react@*" "@romatui/react" "$ROMATUI_ROOT/packages/react"

  # Deduplicate react dependencies: both romatui and the target must use the
  # SAME react/react-dom/react-reconciler instances, otherwise React's context
  # system breaks. Keep the target's copies and point romatui at them.
  for react_pkg in react react-dom react-reconciler; do
    echo "Deduplicating $react_pkg..."

    TARGET_PKG=""
    for dir in "$NODE_MODULES_DIR/.bun"/${react_pkg}@*/node_modules/${react_pkg}; do
      if [ -d "$dir" ]; then
        TARGET_PKG="$dir"
        break
      fi
    done

    if [ -z "$TARGET_PKG" ]; then
      echo "  ⚠ Warning: $react_pkg not found in target project's Bun cache"
      continue
    fi

    echo "  Using target's $react_pkg: $TARGET_PKG"

    # Point romatui's package-level resolution at the target's copy
    ROMATUI_REACT_PKG="$ROMATUI_ROOT/packages/react/node_modules/$react_pkg"
    if [ -e "$ROMATUI_REACT_PKG" ] || [ -L "$ROMATUI_REACT_PKG" ]; then
      rm -rf "$ROMATUI_REACT_PKG"
    fi
    mkdir -p "$(dirname "$ROMATUI_REACT_PKG")"
    ln -s "$TARGET_PKG" "$ROMATUI_REACT_PKG"
    echo "  ✓ Linked packages/react/node_modules/$react_pkg -> target's $react_pkg"

    # Also override the top-level resolution
    ROMATUI_ROOT_PKG="$ROMATUI_ROOT/node_modules/$react_pkg"
    if [ -e "$ROMATUI_ROOT_PKG" ] || [ -L "$ROMATUI_ROOT_PKG" ]; then
      rm -rf "$ROMATUI_ROOT_PKG"
    fi
    ln -s "$TARGET_PKG" "$ROMATUI_ROOT_PKG"
    echo "  ✓ Linked node_modules/$react_pkg -> target's $react_pkg"
  done
fi

echo
echo "✓ RomaTui development linking complete!"
echo "  Selected RomaTui packages will now resolve to your dev version through Bun's cache."
