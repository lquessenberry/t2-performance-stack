#!/usr/bin/env bash
# Pull Broadcom BCM4364 Wi-Fi/BT firmware from the dual-boot macOS volume.
set -euo pipefail
if command -v get-apple-firmware >/dev/null 2>&1; then
  sudo get-apple-firmware get_from_macos
  exit 0
fi
echo "get-apple-firmware not installed. On t2linux Kubuntu:"
echo "  sudo apt install apple-firmware-script   # name varies; see t2linux wiki Wi-Fi"
echo "Then: sudo get-apple-firmware get_from_macos"
echo "Mount the macOS Data volume first if the helper cannot find it."
exit 1
