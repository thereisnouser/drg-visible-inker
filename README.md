# Visible Inker

A Deep Rock Galactic visual mod that makes Kadoc Inkers easier to spot with an animated rainbow glow.

## Features

- Smooth, multicolored emissive overlay with Fresnel rim lighting.
- The overlay uses the original creature mesh and follows its skeletal pose.
- No intentional changes to enemy health, damage, AI, rewards or collision.
- No replacement of original game assets.

## Installation

Download the packaged mod from [GitHub Releases](https://github.com/thereisnouser/drg-visible-inker/releases) when available. Add the PAK or its ZIP archive to MINT and install the selected mods. Do not enable the old Static Glow prototype alongside this version.

## Compatibility

The initial rainbow build was tested in the Season 7 sandbox using MINT. Regular missions, multiplayer compatibility, and the official mod.io approval category have not been verified.

## Development

The repository contains the experimental material function and CPU-side mathematical smoke tests. The playable build also uses custom Unreal Engine 4.27.2 Blueprint and material assets; the complete editor project is not included here.

Run the tests with Python 3.10 or later:

```sh
python -m unittest discover -s tests -v
```

See [shader notes](shaders/README.md) for the material prototype.

Do not commit extracted game content or credentials.

Rock and Stone!
