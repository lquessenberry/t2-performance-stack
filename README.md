# t2-performance-stack

**High-performance T2 Kubuntu stack for the 2019 15-inch Intel MacBook Pro (T2 chip, Vega 20 + UHD 630, 32 GB RAM).**

Native radio/mesh tooling, Bottles (Wine/Proton) for Windows, Waydroid for Android, zram, hybrid graphics tuning, and T2-specific firmware notes. Darling is experimental only.

No FlowOS. No paid layers. Pure open stack that pegs what this hardware can do.

## Quick start (after T2 Kubuntu is installed)

```bash
curl -fsSL https://raw.githubusercontent.com/lquessenberry/t2-performance-stack/main/install.sh | bash
```

Or:

```bash
git clone https://github.com/lquessenberry/t2-performance-stack.git
cd t2-performance-stack
chmod +x install.sh
./install.sh
```

## What this delivers

### Radio / mesh / SDR (native)
- SDR++, Gqrx, GNU Radio
- rtl-sdr, SoapySDR, HackRF, Airspy tools
- Meshtasticd (PPA)
- Chirp
- dialout group + udev so USB radios just work

### Compatibility
- **Bottles** (Flatpak) — best practical Windows path via Wine/Proton
- **Waydroid** — Android apps (GAPPS)
- **Darling** — experimental only; limited GUI success

### T2 + Vega 20 performance levers
- zram with zstd (excellent on 32 GB)
- Wayland preferred
- Hybrid graphics notes (amdgpu + i915)
- VA-API where available
- T2 firmware/module reminders

## T2 base requirement

Use T2Linux project guidance for the initial Kubuntu install (apple-t2 modules, Wi-Fi, audio, Touch Bar, keyboard/trackpad). This stack assumes that base is working.

Hybrid graphics:
- Discrete: Radeon Pro Vega 20 (amdgpu)
- Integrated: Intel UHD 630 (i915)

## Darling reality

Some simple apps work. Full GUI (Safari, creative suites) remains unreliable. Plan on Bottles + native tools + Waydroid.

## Related projects (Dec 2026)

- XNU Linux: arm64 only. No help here.
- Krunkit: Apple Silicon only.
- No modern Safari port for Linux.

## License

MIT for scripts/docs. Third-party tools keep their licenses.
