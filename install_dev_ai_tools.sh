#!/usr/bin/env bash
set -euo pipefail

log() { printf "\n[%s] %s\n" "$(date +'%F %T')" "$*"; }

require_cmd() {
  command -v "$1" >/dev/null 2>&1 || { echo "Missing command: $1"; exit 1; }
}

# --------- Safety checks ----------
if [[ "${EUID}" -eq 0 ]]; then
  echo "Do NOT run this script as root. Run as a normal user with sudo access."
  exit 1
fi

log "Step 0: Update apt and install prerequisites"
sudo apt update
sudo apt install -y curl ca-certificates gnupg git

log "Step 1: Install Node.js 22.x (latest LTS) via NodeSource"
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt install -y nodejs

log "Node/npm versions:"
node -v
npm -v

# --------- Your requested chown (system-wide global dir) ----------
# Note: If you use npm prefix to ~/.npm-global (below), this chown is usually unnecessary.
# You explicitly requested it, so we do it (guarded by existence check).
if [[ -d "/usr/lib/node_modules" ]]; then
  log "Step 2: Fix permissions (as requested): /usr/lib/node_modules"
  sudo chown -R "${USER}:${USER}" /usr/lib/node_modules
else
  log "Step 2: Skip chown - /usr/lib/node_modules does not exist on this system"
fi

# --------- Method B: user-level global installs ----------
log "Step 3: Configure npm global prefix to ~/.npm-global (no sudo for npm -g)"
mkdir -p "${HOME}/.npm-global"
npm config set prefix "${HOME}/.npm-global"

# Add PATH to bashrc (idempotent)
BASHRC="${HOME}/.bashrc"
PATH_LINE='export PATH="$HOME/.npm-global/bin:$PATH"'
if ! grep -Fq "${PATH_LINE}" "${BASHRC}"; then
  echo "${PATH_LINE}" >> "${BASHRC}"
fi

# Make it effective for current shell execution too
export PATH="${HOME}/.npm-global/bin:${PATH}"

log "Step 4: Install Claude Code CLI"
npm install -g @anthropic-ai/claude-code

log "Step 5: Install OpenAI Codex CLI"
npm install -g @openai/codex

log "Step 6: Install Google Gemini CLI"
npm install -g @google/gemini-cli

log "Step 7: Verify installation"
require_cmd node
require_cmd npm
require_cmd claude
require_cmd codex
require_cmd gemini

echo "which node:   $(which node)"
echo "which npm:    $(which npm)"
echo "which claude: $(which claude)"
echo "which codex:  $(which codex)"
echo "which gemini: $(which gemini)"

echo "claude --version:"
claude --version || true
echo "codex --version:"
codex --version || true
echo "gemini --version:"
gemini --version || true

log "Done. Open a new shell or run: source ~/.bashrc"
