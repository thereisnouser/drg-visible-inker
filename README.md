# Visible Inker

A Deep Rock Galactic visual mod in development that aims to make Kadoc Inkers easier to spot with animated rainbow bioluminescence.

**Status:** 0.1.0-dev — asset discovery. No playable mod is available yet.

## Development

The current prototype implements a spatially animated rainbow emissive effect with Fresnel rim lighting. Integration with the original Inker material, MINT, multiplayer and the mod.io category are not verified yet.

Run the CPU-side mathematical smoke tests with Python 3.10 or later:

```sh
python -m unittest discover -s tests -v
```

See [shader notes](shaders/README.md) for the experimental material function.

Do not commit extracted game content or credentials.
