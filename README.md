# DRG Visible Inker

<img src="icon.png" alt="Visible Inker" width="640" />

**Make Kadoc Inkers easier to spot in Deep Rock Galactic.** Visible Inker adds a smoothly animated rainbow glow to the creature's body, helping it stand out against cave surfaces.

**Version 1.0.1 — Stability & Reliability Update.** Basic in-game testing passed with MINT on Season 7 (December 12, 2026).

## ✨ Features

- **Animated rainbow glow** — smoothly shifting colors across the creature's body.
- **Improved visibility** — emissive highlighting makes camouflaged Inkers easier to distinguish from surrounding terrain.
- **Rim lighting** — enhanced edge highlights help define the creature's silhouette.
- **Animation synchronization** — the visual overlay follows the original skeletal pose.
- **Automatic detection** — no additional keybinds or manual activation.
- **Visual-only design** — the overlay has collision and shadow casting disabled; no intentional changes to enemy behavior, health, damage or rewards.

## 🎮 How to use

Install the mod and enter a cave. The rainbow overlay is applied automatically when a Kadoc Inker is detected. No additional controls or configuration are required.

## 📦 Installation

### mod.io

Visit [Visible Inker on mod.io](https://mod.io/g/drg/m/visible-inker) for the official mod listing.

### MINT

1. Download the `VisibleInker-v1.0.1.zip` asset from [GitHub Releases](https://github.com/thereisnouser/drg-visible-inker/releases). Do not download the automatically generated source-code archive.
2. Open **MINT** and add the downloaded archive as a local mod.
3. Enable Visible Inker, install the selected mods, and launch Deep Rock Galactic.

Disable any earlier Visible Inker version or prototype before installing this version. To uninstall, disable or remove Visible Inker in your mod manager and reinstall the remaining selected mods with the game closed.

## 🛠️ Development

Visible Inker uses **Unreal Engine 4.27.2**, Blueprint and HLSL. A dynamically created skeletal mesh component uses the creature's existing geometry and master pose with a custom additive emissive material. The implementation is designed to avoid creating duplicate overlays.

The repository contains the material-function prototype and CPU-side mathematical smoke tests. The complete Unreal editor project is not included, so the repository alone cannot reproduce the playable PAK.

Run the mathematical tests with Python 3.10 or later:

```sh
python -m unittest discover -s tests -v
```

See [shader notes](shaders/README.md) for the material prototype. Extracted game assets are not distributed.

## 🐛 Bug reports

If you experience a crash or visual issue, please [open an issue on GitHub](https://github.com/thereisnouser/drg-visible-inker/issues) or leave a comment on mod.io. Include your mod manager and version, when the issue occurs, whether it happens with only Visible Inker enabled, and a crash log or screenshot if available.

## 📄 License

Original mod code is distributed under the [MIT License](LICENSE). This does not grant rights to third-party game content.

## 🔗 Links

[Releases](https://github.com/thereisnouser/drg-visible-inker/releases) · [Report an issue](https://github.com/thereisnouser/drg-visible-inker/issues) · [Changelog](CHANGELOG.md) · [mod.io](https://mod.io/g/drg/m/visible-inker)

---

*Made by thereisnouser*
