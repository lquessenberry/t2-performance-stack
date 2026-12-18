#!/usr/bin/env bash
# t2-performance-stack — unattended install for 2019 Intel T2 MacBook Pro on Kubuntu
# Assumes T2Linux base (firmware, apple-t2 modules) is already working.
set -euo pipefail

echo "=== T2 Performance Stack (Intel) ==="
echo "Target: 2019 15-inch MacBook Pro (T2, Vega 20, 32 GB)"

# Update base
sudo apt update
sudo apt upgrade -y

# Core tools
sudo apt install -y \
  curl wget git jq \
  build-essential \
  zram-tools \
  mesa-vulkan-drivers mesa-va-drivers \
  vainfo \
  pipewire pipewire-pulse wireplumber \
  flatpak

# zram (excellent on 32 GB)
echo "Configuring zram..."
sudo systemctl enable --now zramswap || true

# Radio / SDR / mesh stack
echo "Installing radio tools..."
sudo apt install -y \
  rtl-sdr soapysdr-module-rtlsdr soapysdr-tools \
  gqrx-sdr gnuradio \
  chirp \
  hackrf airspy

# SDR++ (AppImage or package if available; fallback note)
if ! command -v sdrpp >/dev/null 2>&1; then
  echo "SDR++ not in apt — install AppImage from https://github.com/AlexandreRouma/SDRPlusPlus/releases"
fi

# Meshtasticd
sudo add-apt-repository -y ppa:meshtastic/beta || true
sudo apt update
sudo apt install -y meshtasticd || echo "meshtasticd install skipped (check PPA)"

# Groups for radio hardware
sudo usermod -aG dialout,plugdev "$USER" || true

# Bottles for Windows apps
echo "Installing Bottles..."
flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install --user -y flathub com.usebottles.bottles

# Waydroid for Android
echo "Installing Waydroid..."
curl -s https://repo.waydro.id | sudo bash
sudo apt install -y waydroid || true
# waydroid init -s GAPPS  # run manually if desired

# Performance hints
echo "Setting performance governor preference..."
sudo apt install -y linux-tools-common linux-tools-generic || true

# Hybrid graphics note
cat << 'EOF'

=== Hybrid graphics (Vega 20 + UHD 630) ===
- Discrete: amdgpu
- Integrated: i915
Use `DRI_PRIME=1` for discrete or tools like switcheroo-control / prime-select equivalents.
Check: glxinfo | grep "OpenGL renderer"

=== T2 modules ===
Ensure apple-t2 / T2Linux firmware is loaded for keyboard, trackpad, Touch Bar, audio, Wi-Fi.

=== Next steps ===
1. Log out/in so dialout group takes effect
2. Launch Bottles and create a Windows bottle
3. Run `waydroid init -s GAPPS` if you want Android
4. Plug in an RTL-SDR and test with gqrx or SDR++

Stack ready. Peg it.
EOF
