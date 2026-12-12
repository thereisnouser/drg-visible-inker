# Changelog

## 1.0.1 — Stability & Reliability Update

### Changed

- Added a guard against duplicate mod controller instances in the same world.
- Added validity checks for Inkers, source mesh components, skeletal mesh assets and newly created overlay components.
- Added attachment failure handling and protection against repeated failed overlay creation.
- Improved duplicate overlay detection by checking tagged components.
- Added explicit scan timer cleanup on EndPlay.
- Disabled actor replication and unnecessary actor ticking on the mod controllers.

### Notes

- Rainbow glow, rim lighting and pose synchronization are unchanged.
- Basic in-game testing passed with MINT on Season 7 (December 12, 2026).
- This update hardens the mod against invalid states. Previously reported crashes have not been reproduced; their root cause remains unconfirmed. Full multiplayer, MintCat and built-in mod loader regression testing remains outstanding.

## 1.0.0

### Added
- Initial playable release build of Visible Inker.
- Animated rainbow emissive overlay with Fresnel rim lighting for Kadoc Inkers.
- Automatic creature detection and skeletal pose synchronization.
- Duplicate overlay protection using actor tags.
- Collision-free visual overlay with shadow casting disabled.

### Notes

- Tested on the latest Deep Rock Galactic Season 7 update (December 2026).

## 0.1.0-dev

### Added
- Experimental animated rainbow emissive material function.
- CPU-side mathematical smoke tests.
