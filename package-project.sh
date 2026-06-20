#!/bin/bash
# =============================================================================
# Package project for sharing — my-nextjs-app
# =============================================================================
# Creates a clean zip archive containing only the source files needed for
# GitHub or sharing. Excludes node_modules, .sst, .next, and other
# auto-generated files.
#
# Usage:
#   ./package-project.sh                          # Creates my-nextjs-app.zip
#   ./package-project.sh -o myapp.zip             # Creates myapp.zip
#   ./package-project.sh --output myapp.zip       # Same
# =============================================================================

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_NAME="my-nextjs-app"
OUTPUT="${PROJECT_NAME}.zip"

# Parse arguments
while [[ $# -gt 0 ]]; do
  case "$1" in
    -o|--output)
      OUTPUT="${2:-${PROJECT_NAME}.zip}"
      shift 2
      ;;
    *)
      echo "Unknown option: $1"
      echo "Usage: $0 [-o output-name.zip]"
      exit 1
      ;;
  esac
done

# Ensure .zip extension
OUTPUT="${OUTPUT%.zip}.zip"

echo "=============================================="
echo "Packaging: $PROJECT_NAME"
echo "Output:    $OUTPUT"
echo "=============================================="

# Change to project directory
cd "$PROJECT_DIR"

# Remove existing zip if present
if [ -f "$OUTPUT" ]; then
  rm "$OUTPUT"
  echo "  Removed existing: $OUTPUT"
fi

# ---------------------------------------------------------------------------
# Define the files and directories to include
# ---------------------------------------------------------------------------
INCLUDE=(
  # Root level
  ".gitignore"
  "sst.config.ts"
  "stacks/MyStack.ts"
  "package.json"
  "tsconfig.json"
  "sst-env.d.ts"
  "README.md"

  # Web app — source code
  "web/src"
  "web/public"
  "web/package.json"
  "web/tsconfig.json"
  "web/next.config.ts"
  "web/postcss.config.mjs"
  "web/eslint.config.mjs"
  "web/sst-env.d.ts"
  "web/README.md"
  "web/.gitignore"

  # Documentation
  "SSTv4-Nextjs-CDN-Deployment-Guide.md"
  "Deployment-Troubleshooting-SSTv4.md"
  "GITHUB-PUSH-PROCEDURE.md"
  "CICD-Deployment-Options.md"
  "StaticandDynamicContents.md"
  "files-needed.txt"

  # Scripts
  "check-aws-resources.sh"
  "cleanup-aws-resources.sh"
  "package-project.sh"
)

# ---------------------------------------------------------------------------
# Build the zip
# ---------------------------------------------------------------------------
echo "  Adding files..."

zip -r "$OUTPUT" "${INCLUDE[@]}" \
  --exclude \
    "*/node_modules/*" \
    "*/.next/*" \
    "*/.sst/*" \
    "*/.open-next/*" \
    "*.log" \
    "*.pem" \
    ".DS_Store" \
    "Thumbs.db" \
    "*/next-env.d.ts" \
  > /dev/null 2>&1

# ---------------------------------------------------------------------------
# Summary
# ---------------------------------------------------------------------------
SIZE=$(du -h "$OUTPUT" | cut -f1)
COUNT=$(unzip -l "$OUTPUT" 2>/dev/null | tail -1 | awk '{print $2}')

echo ""
echo "=============================================="
echo "✅ Package created successfully!"
echo "  File:    $OUTPUT"
echo "  Size:    $SIZE"
echo "  Files:   $COUNT"
echo "=============================================="
echo ""
echo "To extract:"
echo "  unzip $OUTPUT -d destination-folder"
echo ""
