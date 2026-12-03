#!/bin/bash
# Install the Google Workspace CLI (gwscli):
# https://developers.google.com/workspace/guides/workspace-cli
#
# gwscli is distributed only from dl.google.com without versioned URLs, so mise
# cannot manage it. Delegate to Google's official installer, which picks the
# binary for this OS/arch and installs it to ~/.local/bin.
#
# Env overrides:
#   GWSCLI_INSTALL_DIR  install destination (read by the official installer)
#   GWSCLI_FORCE        set to reinstall (= update) even if already present
set -euo pipefail

if command -v gwscli >/dev/null 2>&1 && [ -z "${GWSCLI_FORCE:-}" ]; then
  echo "gwscli already installed: $(command -v gwscli)"
  exit 0
fi

curl -fsSL https://dl.google.com/workspace-cli/install.sh | bash
