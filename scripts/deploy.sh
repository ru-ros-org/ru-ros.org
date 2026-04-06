#!/usr/bin/env bash
# deploy.sh — Build the Nuxt site and push it to the web root.
# Idempotent: safe to re-run at any time.
# Run as root (or any user that can write to /var/www/ru-ros.org).
#
# Usage: bash scripts/deploy.sh

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SITE_DIR="$REPO_DIR/site"
WEB_ROOT="/var/www/ru-ros.org"
CADDY_CONFIG="/etc/caddy/Caddyfile"

info() { echo -e "\033[1;34m[INFO]\033[0m  $*"; }
ok()   { echo -e "\033[1;32m[ OK ]\033[0m  $*"; }
warn() { echo -e "\033[1;33m[WARN]\033[0m  $*"; }
die()  { echo -e "\033[1;31m[FAIL]\033[0m  $*" >&2; exit 1; }

# ── 1. Check Node.js ──────────────────────────────────────────────────────────
command -v node &>/dev/null || die "Node.js is not installed. Run scripts/install.sh first."
command -v npm  &>/dev/null || die "npm is not installed."

info "Node $(node --version) / npm $(npm --version)"

# ── 2. Install / update dependencies ─────────────────────────────────────────
info "Installing npm dependencies..."
cd "$SITE_DIR"
# npm install (not ci) to tolerate lockfile version mismatches across npm versions
npm install --prefer-offline 2>&1

# ── 3. Generate static site ───────────────────────────────────────────────────
info "Generating static site (nuxi generate)..."
npx nuxi generate 2>&1
ok "Static site generated → $SITE_DIR/.output/public/"

# ── 4. Sync to web root ───────────────────────────────────────────────────────
info "Syncing to $WEB_ROOT ..."
rsync \
    --archive \
    --checksum \
    --delete \
    --verbose \
    "$SITE_DIR/.output/public/" \
    "$WEB_ROOT/"
ok "Files synced to $WEB_ROOT"

# ── 5. Fix web root ownership (Caddy needs read access) ───────────────────────
chown -R caddy:caddy "$WEB_ROOT" 2>/dev/null || \
    warn "Could not chown $WEB_ROOT — Caddy may fail to serve files if run as non-root."

# ── 6. Reload Caddy ───────────────────────────────────────────────────────────
info "Reloading Caddy..."
if command -v caddy &>/dev/null && [ -f "$CADDY_CONFIG" ]; then
    if caddy reload --config "$CADDY_CONFIG" 2>/dev/null; then
        ok "Caddy reloaded."
    elif sudo caddy reload --config "$CADDY_CONFIG" 2>/dev/null; then
        ok "Caddy reloaded (via sudo)."
    else
        warn "caddy reload failed — try: sudo systemctl restart caddy"
    fi
else
    warn "Caddy not found or Caddyfile missing — skipping reload."
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
ok "Deploy complete! Site is live at https://ru-ros.org"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
