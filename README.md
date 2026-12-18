# T2 Performance Stack

High-performance multi-app compatibility and radio stack for **T2 Kubuntu** on 2019 Intel MacBook Pros (i9 + Radeon Pro Vega 20 + 32 GB).

Prioritizes native Linux performance, then mature compatibility layers:

1. **Native** — radio tools, productivity, creative apps
2. **Windows** — Bottles + Wine/Proton
3. **Android** — Waydroid (Wayland)
4. **macOS** — Darling (experimental; only for titles that actually work)

## What it installs

- Flathub + Bottles
- Waydroid (requires Wayland session)
- Radio stack: rtl-sdr, gqrx, gnuradio, Chirp (pipx), Meshtastic (PPA + desktop)
- zram for swap (protects non-replaceable SSD)
- Basic T2 performance flags / groups

Darling is documented but left optional (long source build).

## Quick start

After a clean T2 Kubuntu install and Wayland session:

```bash
curl -fsSL https://raw.githubusercontent.com/lquessenberry/t2-performance-stack/main/install.sh | bash
```

Or clone and run locally:

```bash
git clone https://github.com/lquessenberry/t2-performance-stack.git
cd t2-performance-stack
chmod +x install.sh
./install.sh
```

Log out/in after install for group changes. Prefer a Wayland session for Waydroid.

## Performance notes (T2 2019 15")

- Enable zram (script does this)
- Use Wayland
- Prefer AMD Vega 20 for GPU-accelerated workloads (SDR++, Wine/Proton)
- VA-API hardware decode where available
- Keep t2linux kernel + modules current
- Optional thermal tweaks from t2linux wiki for higher sustained clocks

## Darling status (Dec 2026)

Experimental. Steam, VLC, Cuphead, Age of Empires II, simple Cocoa/Carbon apps, and Darling’s own Finder/System Preferences currently run. Complex GUI apps (Final Cut, Adobe, full Xcode, etc.) do not. Mach IPC overhead via darlingserver; graphics via Vulkan/Metal translation.

AppDB: https://appdb.darlinghq.org

## License

MIT — use freely, no warranty.
