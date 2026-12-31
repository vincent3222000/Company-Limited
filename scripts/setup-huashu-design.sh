#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_DIR="${REPO_ROOT}/.agents/skills/huashu-design"

echo "==> Setting up huashu-design in: ${SKILL_DIR}"

if command -v npm >/dev/null 2>&1; then
  echo "==> Installing Node dependencies (pdf-lib, playwright, pptxgenjs)..."
  npm install --omit=dev --prefix "${SKILL_DIR}"
else
  echo "WARN: npm not found; skipping Node dependencies."
fi

if command -v python3 >/dev/null 2>&1; then
  echo "==> Installing Python dependencies for PPTX export (python-pptx, pillow, pypdfium2)..."
  python3 -m pip install --quiet --break-system-packages python-pptx pillow pypdfium2 \
    || python3 -m pip install --quiet python-pptx pillow pypdfium2
fi

echo "==> Verifying huashu-design environment..."
python3 "${SKILL_DIR}/scripts/hd.py" start info "setup-check"
echo "==> Done."
