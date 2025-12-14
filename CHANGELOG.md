# Changelog

All notable changes to the Chrome Extension Icons skill will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2024-12-15

### Added
- Initial release of Chrome Extension Icons skill
- Search functionality for 275,000+ icons from Iconify API
- Automatic icon generation in 4 sizes (16x16, 32x32, 48x48, 128x128)
- Custom color support for single-color SVG icons
- Local SVG file conversion to PNG formats
- Batch processing for multiple projects via JSON configuration
- Automatic manifest.json creation and updates
- Comprehensive error handling with automatic retries
- Support for all major package managers (npm, yarn, pnpm, bun)
- Detailed documentation (README, SKILL.md, usage examples)
- Full test suite with 32 test cases
- Cross-platform support (macOS, Linux, Windows)

### Technical Details
- Integration with Iconify API (https://iconify.design/)
- Image processing using Sharp v0.33.5
- Node.js >= 14.15.0 compatibility
- Transparent PNG output with optimal compression
- Performance: < 3 seconds per icon generation
- Average file size: 3-4 KB for all 4 icons

### Documentation
- README.md with complete feature list
- QUICKSTART.md for immediate usage
- skill/SKILL.md with detailed workflow instructions
- skill/examples/usage.md with 10 usage scenarios
- TEST_REPORT.md with comprehensive test results
- PUBLISHING_GUIDE.md with release instructions

### Known Limitations
- Complex SVG features (gradients, filters) may render with artifacts
- Requires libvips installation on some platforms (documented in README)
- API rate limiting handled with automatic retry logic

[1.0.0]: https://github.com/YOUR_USERNAME/chrome-extension-icons-skill/releases/tag/v1.0.0
