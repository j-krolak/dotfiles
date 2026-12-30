#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

# Packages are not installed here: git, stow, fish, pipewire, wireplumber,
# networkmanager and bluez have to be in place first.

stow --restow --target="$HOME" anki claude fastfetch fish herdr hypr kitty nvim \
	rofi waybar mako scripts tmux yazi

# voxtype/wayscriber/hyprpolkitagent left out: autostart.lua starts them, and
# their units want graphical-session.target, never reached without uwsm.
systemctl --user enable --now pipewire pipewire-pulse wireplumber
sudo systemctl enable --now NetworkManager bluetooth

[ "$SHELL" = "$(command -v fish)" ] || chsh -s "$(command -v fish)"

cat <<'EOF'

Set by hand: va_driver + VA-API package, monitors.lua outputs,
Wallpapers (gitignored).
Then log in on TTY1.
EOF
