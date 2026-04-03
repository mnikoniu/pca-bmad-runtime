#!/usr/bin/env bash
set -euo pipefail

# eco workspace setup
# Generates a multi-root workspace file for cross-org BMAD collaboration.
# Assumes repos already exist locally.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEFAULT_WORKSPACE_ROOT="$(dirname "$(dirname "$SCRIPT_DIR")")"

usage() {
  cat <<EOF
Usage: $(basename "$0") [OPTIONS]

Generates a VS Code / Windsurf multi-root workspace file.

Options:
  --root DIR          Workspace root directory (default: $DEFAULT_WORKSPACE_ROOT)
  --bmad DIR          Path to bmad runtime repo (default: <root>/bmad)
  --docs DIR          Path to docs nexus (default: <root>/docs). Omit with --no-docs.
  --collab NAME       Name of a project under docs-collab/ to include (repeatable)
  --no-docs           Exclude the docs nexus (for external collaborators)
  --output FILE       Output workspace file path (default: <root>/pca-collab.code-workspace)
  -h, --help          Show this help
EOF
  exit 0
}

WORKSPACE_ROOT="$DEFAULT_WORKSPACE_ROOT"
BMAD_DIR=""
DOCS_DIR=""
INCLUDE_DOCS=true
COLLAB_NAMES=()
OUTPUT=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --root)       WORKSPACE_ROOT="$2"; shift 2 ;;
    --bmad)       BMAD_DIR="$2"; shift 2 ;;
    --docs)       DOCS_DIR="$2"; shift 2 ;;
    --collab)     COLLAB_NAMES+=("$2"); shift 2 ;;
    --no-docs)    INCLUDE_DOCS=false; shift ;;
    --output)     OUTPUT="$2"; shift 2 ;;
    -h|--help)    usage ;;
    *)            echo "Unknown option: $1"; usage ;;
  esac
done

# Resolve defaults
BMAD_DIR="${BMAD_DIR:-$WORKSPACE_ROOT/bmad}"
DOCS_DIR="${DOCS_DIR:-$WORKSPACE_ROOT/docs}"
OUTPUT="${OUTPUT:-$WORKSPACE_ROOT/pca-collab.code-workspace}"

# Auto-detect collab repos if none specified
COLLAB_BASE="$WORKSPACE_ROOT/docs-collab"
if [[ ${#COLLAB_NAMES[@]} -eq 0 && -d "$COLLAB_BASE" ]]; then
  for dir in "$COLLAB_BASE"/*/; do
    if [[ -d "$dir" ]]; then
      name="$(basename "$dir")"
      COLLAB_NAMES+=("$name")
    fi
  done
fi

# Validate directories exist
if [[ ! -d "$BMAD_DIR" ]]; then
  echo "Error: bmad runtime not found at $BMAD_DIR"
  exit 1
fi

if [[ "$INCLUDE_DOCS" == true && ! -d "$DOCS_DIR" ]]; then
  echo "Error: docs nexus not found at $DOCS_DIR"
  exit 1
fi

if [[ ${#COLLAB_NAMES[@]} -eq 0 ]]; then
  echo "Warning: no projects found in $COLLAB_BASE"
fi

# Build the workspace JSON
FOLDERS="["

# bmad runtime first
FOLDERS+="
    { \"name\": \"bmad\", \"path\": \"$BMAD_DIR\" }"

# docs nexus (PCA contributors)
if [[ "$INCLUDE_DOCS" == true ]]; then
  FOLDERS+=",
    { \"name\": \"docs\", \"path\": \"$DOCS_DIR\" }"
fi

# collab repos
for collab in "${COLLAB_NAMES[@]}"; do
  collab_path="$COLLAB_BASE/$collab"
  if [[ -d "$collab_path" ]]; then
    FOLDERS+=",
    { \"name\": \"docs-collab/$collab\", \"path\": \"$collab_path\" }"
  else
    echo "Warning: $collab_path not found, skipping"
  fi
done

FOLDERS+="
  ]"

cat > "$OUTPUT" <<EOF
{
  "folders": $FOLDERS,
  "settings": {}
}
EOF

echo "Workspace file written to: $OUTPUT"
echo ""
echo "Included roots:"
echo "  - bmad: $BMAD_DIR"
if [[ "$INCLUDE_DOCS" == true ]]; then
  echo "  - docs: $DOCS_DIR"
fi
for collab in "${COLLAB_NAMES[@]}"; do
  collab_path="$COLLAB_BASE/$collab"
  if [[ -d "$collab_path" ]]; then
    echo "  - docs-collab/$collab: $collab_path"
  fi
done
echo ""
echo "Open in your IDE: code \"$OUTPUT\""
