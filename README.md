# t2-performance-stack

High-performance **T2 Kubuntu** stack for the **2019 15-inch Intel MacBook Pro** (MacBookPro15,3, T2, Vega 20 + UHD 630, 32 GB).

Native first. Bottles second. Waydroid third. **Darling last, optional, not in `install.sh`.**

No FlowOS. No arm64 research. No paid layers.

## Order (do not skip)

1. t2linux **Kubuntu 24.04** ISO (not GNOME Ubuntu). Reduced Security in T2 Startup Security Utility.
2. First boot, extract Wi-Fi firmware from the macOS volume (`firmware-from-macos.sh`).
3. `bootstrap-kubuntu.sh` on the Mac Downloads copy: ArtCraft office, Docker CE, DDEV, browsers.
4. **This repo** `install.sh`: zram, GRUB T2 params, Bottles, Waydroid, radio/mesh, switcheroo.
5. Prove native + Bottles + Waydroid on Vega 20.
6. Darling only if a specific macOS binary from AppDB actually runs. Not Xcode, not Adobe, not Logic.

## One-liner (after this branch is on `main`)

```bash
curl -fsSL https://raw.githubusercontent.com/lquessenberry/t2-performance-stack/main/install.sh | bash
```

Until merge, use `intel-performance`:

```bash
curl -fsSL https://raw.githubusercontent.com/lquessenberry/t2-performance-stack/intel-performance/install.sh | bash
```

## Kernel

Use the kernel that ships on the t2linux Kubuntu ISO (`linux-t2` / 7.3.x). Do not `apt upgrade` onto a stock Ubuntu kernel.

GRUB (applied by `install.sh`):

`intel_iommu=on iommu=pt pcie_ports=compat`

Thunderbolt: try `pcie_ports=native` if docks fail. Suspend: `pm_async=off` if s2idle is dirty.

t2bce stays out of tree. Keyboard, trackpad, Touch Bar path, audio, camera depend on it. Touch Bar display bits are in 6.15+; internal USB still t2bce.

## What install.sh delivers

- zram zstd ~25% of RAM (protects the soldered SSD)
- switcheroo-control + VA-API + Vulkan
- Bottles (Windows / Proton)
- Waydroid package (GAPPS init is manual, Wayland only)
- rtl-sdr, Gqrx, GNU Radio, HackRF, Airspy, Chirp, Meshtasticd + desktop
- dialout/plugdev/video/render groups

## Darling

Experimental. Mach IPC tax. Usable for a short list (Steam CEF, VLC, some games). Not the office/creative path. ArtCraft + OnlyOffice + Bottles cover that.

## Hardware

- Discrete: Radeon Pro Vega 20 (`amdgpu`) — `DRI_PRIME=1` or `switcherooctl launch`
- Integrated: Intel UHD 630 (`i915`)
- Wi-Fi: BCM4364 firmware from macOS
- Touch Bar: tiny-dfr (ISO) + t2bce

## License

MIT for scripts/docs. Third-party tools keep their licenses.
