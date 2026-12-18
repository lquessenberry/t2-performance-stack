#!/usr/bin/env bash
# t2-performance-stack — 2019 Intel T2 MacBook Pro (MacBookPro15,3)
# Vega 20 + UHD 630, 32 GB. Kubuntu t2linux already installed.
# Order: native → Bottles → Waydroid. Darling is NOT installed here.
set -euo pipefail

echo "=== T2 Performance Stack (Intel) ==="
echo "Target: MacBookPro15,3  i9 / Vega 20 / 32 GB"
echo "Darling is skipped on purpose."

sudo apt update
sudo apt install -y \
  curl wget git jq gnupg ca-certificates \
  build-essential \
  zram-tools \
  mesa-vulkan-drivers mesa-va-drivers vainfo \
  pipewire pipewire-pulse wireplumber \
  switcheroo-control \
  flatpak \
  rtl-sdr soapysdr-module-rtlsdr soapysdr-tools \
  gqrx-sdr gnuradio \
  hackrf airspy \
  python3-serial python3-wxgtk4.0 pipx \
  linux-tools-common

# chirp package name varies
sudo apt install -y chirp || sudo apt install -y chirp-next || true

# zram — keep swap off the soldered SSD
echo "Configuring zram..."
if [ -f /etc/default/zramswap ]; then
  sudo sed -i 's/^#\?ALGO=.*/ALGO=zstd/' /etc/default/zramswap || true
  sudo sed -i 's/^#\?PERCENT=.*/PERCENT=25/' /etc/default/zramswap || true
fi
sudo systemctl enable --now zramswap || true

# Meshtastic
sudo add-apt-repository -y ppa:meshtastic/beta || true
sudo apt update
sudo apt install -y meshtasticd || echo "WARN: meshtasticd skipped"

sudo usermod -aG dialout,plugdev,video,render "$USER" || true

# GRUB T2 / hybrid graphics
GRUB_ADD="intel_iommu=on iommu=pt pcie_ports=compat"
if [ -f /etc/default/grub ]; then
  if ! grep -q 'intel_iommu=on' /etc/default/grub; then
    echo "Adding T2 kernel params to GRUB: $GRUB_ADD"
    sudo sed -i "s/^GRUB_CMDLINE_LINUX_DEFAULT=\"/GRUB_CMDLINE_LINUX_DEFAULT=\"${GRUB_ADD} /" /etc/default/grub
    sudo update-grub || true
  fi
fi
sudo systemctl enable --now switcheroo-control || true

# Flathub + Bottles + Meshtastic desktop
flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install --user -y flathub com.usebottles.bottles
flatpak install --user -y flathub org.meshtastic.MeshtasticDesktop || true

# Waydroid (Wayland session required). GAPPS init is manual.
if ! command -v waydroid >/dev/null 2>&1; then
  curl -fsSL https://repo.waydro.id | sudo bash
  sudo apt install -y waydroid || echo "WARN: waydroid skipped"
fi

if ! command -v sdrpp >/dev/null 2>&1; then
  echo "SDR++ is not in Ubuntu 24.04 apt. Get the AppImage: https://github.com/AlexandreRouma/SDRPlusPlus/releases"
fi

cat << 'EOF'

=== Hybrid graphics (Vega 20 + UHD 630) ===
Discrete: amdgpu    Integrated: i915
DRI_PRIME=1 <app>   or  switcherooctl launch <app>
glxinfo -B | grep renderer
vainfo

=== T2 firmware (dual-boot) ===
sudo bash firmware-from-macos.sh
# or: get-apple-firmware get_from_macos

=== Next ===
1. Reboot once so GRUB params + zram + groups apply
2. Bottles → new bottle (this is the Windows path)
3. waydroid init -s GAPPS   (only on a Wayland session)
4. Do not build Darling until native + Bottles + Waydroid are proven

Stack ready. Native first. Darling last.
EOF
