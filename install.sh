#!/usr/bin/env bash
# T2 Performance Stack installer
# Target: T2 Kubuntu (Wayland preferred) on 2019 Intel MacBook Pro
# Layers: native radio + Bottles (Windows) + Waydroid (Android) + optional Darling notes

set -euo pipefail

echo "=== T2 Performance Stack ==="
echo "Requires sudo. Prefer Wayland session."

# Base packages
sudo apt update
sudo apt install -y \
  flatpak curl ca-certificates \
  rtl-sdr gqrx-sdr gnuradio gr-osmosdr \
  python3-serial python3-wxgtk4.0 pipx \
  zram-tools

# Groups
sudo usermod -aG dialout "$USER" || true

# Flathub
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install -y flathub com.usebottles.bottles

# Waydroid (Android)
if ! command -v waydroid >/dev/null 2>&1; then
  curl -s https://repo.waydro.id | sudo bash
  sudo apt install -y waydroid
  echo "Waydroid installed. After reboot run: waydroid init -s GAPPS"
fi

# Meshtastic
sudo add-apt-repository -y ppa:meshtastic/beta || true
sudo apt update
sudo apt install -y meshtasticd || true
flatpak install -y flathub org.meshtastic.MeshtasticDesktop || true

# Chirp via pipx
pipx install chirp || pipx upgrade chirp || true

# zram enable
if [ -f /etc/default/zramswap ]; then
  sudo sed -i 's/^#\?ALGO=.*/ALGO=zstd/' /etc/default/zramswap || true
  sudo sed -i 's/^#\?PERCENT=.*/PERCENT=50/' /etc/default/zramswap || true
  sudo systemctl enable --now zramswap || true
fi

echo
echo "=== Done ==="
echo "Log out and back in (or reboot) for group changes."
echo "Use a Wayland session for best Waydroid results."
echo "Optional: build Darling from source — see https://docs.darlinghq.org/build-instructions.html"
echo "Radio tools, Bottles, and Waydroid are ready."
