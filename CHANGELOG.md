# Changelog

All notable changes to Amazon Link Converter will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.2.0] - 2025-11-04

### Added
- Audio feedback for conversions
  - Success sound: Purr.aiff
  - Failure sound: Sosumi.aiff
- Enhanced logging with ✓/✗ symbols for success/failure

### Changed
- Improved user experience with immediate audio feedback
- Updated documentation to reflect audio features

## [1.1.0] - 2025-11-04

### Added
- Organized installation structure following macOS conventions
  - Scripts installed to `~/Library/Scripts/amazon-link-converter/`
  - Service config in `~/Library/LaunchAgents/`
  - Logs in `~/Library/Logs/`
- One-click installer script (`install-service.sh`)
- Comprehensive documentation (README.md, INSTALL.md)
- Automatic service restart on login via LaunchAgent

### Changed
- Reorganized file structure for better maintainability
- Updated plist to use organized paths with `$HOME` variable
- Improved installer to create all necessary directories

### Fixed
- Path references now use proper home directory expansion

## [1.0.0] - 2025-11-04

### Added
- Initial release
- Background clipboard monitoring service
- Automatic Amazon link conversion with affiliate tag
- macOS notification support
- Logging to `~/Library/Logs/amazon-link-converter.log`
- Manual conversion tool (`amazon-link-converter.sh`)
- Store ID hardcoded to `infophreak-20`
- 2-second clipboard polling interval
- LaunchAgent configuration for auto-start

### Features
- Strips all query parameters from Amazon URLs
- Replaces with single `?tag=infophreak-20` parameter
- Preserves product path and domain
- Only converts links not already tagged
- Prevents duplicate conversions of same clipboard content

---

## Version History Summary

- **v1.2.0** - Audio feedback (Purr/Sosumi sounds)
- **v1.1.0** - Organized macOS structure, professional installer
- **v1.0.0** - Initial working version with clipboard monitoring
