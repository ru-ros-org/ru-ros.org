#!/usr/bin/env bash
# install.sh — One-time server setup for ru-ros.org
# Idempotent: safe to re-run after updates.
# Must be run as root on Ubuntu 22.04+ server.
#
# Usage: sudo bash scripts/install.sh

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

info()  { echo -e "\033[1;34m[INFO]\033[0m  $*"; }
ok()    { echo -e "\033[1;32m[ OK ]\033[0m  $*"; }
warn()  { echo -e "\033[1;33m[WARN]\033[0m  $*"; }
die()   { echo -e "\033[1;31m[FAIL]\033[0m  $*" >&2; exit 1; }

[[ $EUID -eq 0 ]] || die "This script must be run as root (sudo)."

# ── 1. System packages ────────────────────────────────────────────────────────
info "Installing system dependencies..."
apt-get update -qq
DEBIAN_FRONTEND=noninteractive apt-get install -y \
    rsync curl gnupg \
    debian-keyring debian-archive-keyring apt-transport-https \
    logrotate

# ── 2. Node.js ────────────────────────────────────────────────────────────────
info "Checking Node.js..."
if ! command -v node &>/dev/null || [[ $(node -e 'process.stdout.write(process.versions.node.split(".")[0])') -lt 20 ]]; then
    info "Installing Node.js 22 via NodeSource..."
    curl -fsSL https://deb.nodesource.com/setup_22.x | bash -
    DEBIAN_FRONTEND=noninteractive apt-get install -y nodejs
    ok "Node.js installed: $(node --version)"
else
    ok "Node.js already installed: $(node --version)"
fi

# ── 3. Caddy ──────────────────────────────────────────────────────────────────
info "Checking Caddy..."
if ! command -v caddy &>/dev/null; then
    info "Installing Caddy..."
    curl -1sLf 'https://dl.cloudsmith.io/public/caddy/stable/gpg.key' \
        | gpg --dearmor -o /usr/share/keyrings/caddy-stable-archive-keyring.gpg
    curl -1sLf 'https://dl.cloudsmith.io/public/caddy/stable/debian.deb.txt' \
        | tee /etc/apt/sources.list.d/caddy-stable.list > /dev/null
    apt-get update -qq
    DEBIAN_FRONTEND=noninteractive apt-get install -y caddy
    ok "Caddy installed: $(caddy version)"
else
    ok "Caddy already installed: $(caddy version)"
fi

# ── 4. Directories ────────────────────────────────────────────────────────────
info "Creating directories..."
mkdir -p /var/lib/ros-mirror/ros2
mkdir -p /var/log/ros-mirror
mkdir -p /var/www/ru-ros.org
mkdir -p /var/log/caddy

# ── 5. Dedicated system user ──────────────────────────────────────────────────
info "Ensuring ros-mirror system user exists..."
if ! id ros-mirror &>/dev/null; then
    useradd --system --no-create-home --shell /usr/sbin/nologin ros-mirror
    ok "User 'ros-mirror' created."
else
    ok "User 'ros-mirror' already exists."
fi

# ── 6. Permissions ────────────────────────────────────────────────────────────
info "Setting permissions..."
chown -R ros-mirror:ros-mirror /var/lib/ros-mirror /var/log/ros-mirror
chmod 755 /var/lib/ros-mirror /var/log/ros-mirror

# /var/www/ru-ros.org is written by deploy.sh (run as root), served by Caddy
chown -R caddy:caddy /var/www/ru-ros.org

# Caddy must own its log directory
chown -R caddy:caddy /var/log/caddy

# ── 7. Sync script ────────────────────────────────────────────────────────────
info "Installing sync script..."
install -o root -g root -m 755 "$REPO_DIR/mirror/sync.sh" /usr/local/bin/ros-mirror-sync.sh
ok "Sync script → /usr/local/bin/ros-mirror-sync.sh"

# ── 8. Systemd units ──────────────────────────────────────────────────────────
info "Installing systemd units..."
install -o root -g root -m 644 "$REPO_DIR/mirror/ros2-mirror.service" /etc/systemd/system/
install -o root -g root -m 644 "$REPO_DIR/mirror/ros2-mirror.timer"   /etc/systemd/system/

systemctl daemon-reload
systemctl enable --now ros2-mirror.timer
ok "systemd timer enabled and started."

# ── 9. Logrotate ─────────────────────────────────────────────────────────────
info "Installing logrotate config..."
install -o root -g root -m 644 "$REPO_DIR/mirror/logrotate.conf" /etc/logrotate.d/ros-mirror
ok "Logrotate config installed."

# ── 10. Caddy config ──────────────────────────────────────────────────────────
info "Installing Caddyfile..."
install -o root -g root -m 644 "$REPO_DIR/caddy/Caddyfile" /etc/caddy/Caddyfile
install -o root -g root -m 644 "$REPO_DIR/caddy/browse.html" /etc/caddy/browse.html

caddy validate --config /etc/caddy/Caddyfile \
    || die "Caddyfile validation failed — fix it before restarting Caddy."

systemctl enable caddy
systemctl restart caddy
ok "Caddy restarted."

# ── 11. Summary ───────────────────────────────────────────────────────────────
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
ok "Installation complete!"
echo ""
echo "  Next steps:"
echo "  1. Deploy the site:          bash scripts/deploy.sh"
echo "  2. Run first mirror sync:    sudo systemctl start ros2-mirror.service"
echo "  3. Follow sync logs:         sudo journalctl -fu ros2-mirror.service"
echo "     or:                       sudo tail -f /var/log/ros-mirror/sync.log"
echo "  4. Check timer status:       systemctl list-timers ros2-mirror.timer"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
