# Chrome Extension Icons - Automated Icon Generator

[![Version](https://img.shields.io/badge/version-1.0.0-blue)](https://github.com/Boulea7/ChromeExtensionIconsSkill/releases)
[![License](https://img.shields.io/badge/license-MIT-green)](https://github.com/Boulea7/ChromeExtensionIconsSkill/blob/main/LICENSE)
[![Node](https://img.shields.io/badge/node-%3E%3D18.17.0-brightgreen)](https://nodejs.org/)
[![Icons](https://img.shields.io/badge/icons-275%2C000%2B-orange)](https://iconify.design/)

English | [简体中文](./README.md)

A powerful command-line tool for automatically searching, downloading, and generating icons for Chrome browser extensions. Search from Iconify's library of 275,000+ free icons, automatically generate PNG icons in 4 required sizes (16x16, 32x32, 48x48, 128x128), and update your `manifest.json` configuration.

## ✨ Features

- 🔍 **Massive Icon Library** - Search 275,000+ free open-source icons from Iconify
- 🎨 **Auto-Generate** - One-click generation of 4 PNG sizes required by Chrome
- 🌈 **Color Customization** - Apply custom brand colors (for single-color SVGs)
- 📁 **Local SVG Conversion** - Convert your own SVG logos
- 📦 **Batch Processing** - Process multiple projects at once via JSON config
- ⚙️  **Auto-Configuration** - Intelligently updates manifest.json icons config
- ⚡ **Blazing Fast** - < 3 seconds per icon generation
- 💎 **Optimized Files** - Only 3-4 KB total for all 4 icons
- 🔄 **Error Recovery** - Automatic retry on network errors

## 📸 Demo

```bash
# Search icons
$ node skill/scripts/generate-icons.js search "calendar"

🔍 Searching for "calendar"...
✨ Found 32 icons:

1. mdi:calendar
   Preview: https://icon-sets.iconify.design/mdi/icons/calendar.html

2. mdi:calendar-outline
   Preview: https://icon-sets.iconify.design/mdi/icons/calendar-outline.html

...

# Generate icons
$ node skill/scripts/generate-icons.js generate --icon "mdi:calendar" --output "./icons"

⬇️  Downloading: mdi:calendar
✓ Downloaded 240 bytes
🔄 Converting to PNG...
✓ Generated 16x16: icons/icon16.png (0.2 KB)
✓ Generated 32x32: icons/icon32.png (0.2 KB)
✓ Generated 48x48: icons/icon48.png (0.3 KB)
✓ Generated 128x128: icons/icon128.png (0.6 KB)
📝 Updating manifest.json...
✓ Created: ./manifest.json

✅ Icon generation complete!
```

## 🚀 Quick Start

### Prerequisites

- **Node.js** >= 18.17.0
- **Package Manager**: npm, yarn, pnpm, or bun

### Installation

```bash
# Clone the repository
git clone https://github.com/Boulea7/ChromeExtensionIconsSkill.git
cd ChromeExtensionIconsSkill

# Install dependencies
cd skill
npm install
```

### Basic Usage

#### 1. Search Icons

```bash
node skill/scripts/generate-icons.js search "calendar"
```

Search from 275,000+ icons and get relevant results with preview links.

#### 2. Generate Icons

```bash
node skill/scripts/generate-icons.js generate \
  --icon "mdi:calendar" \
  --output "./icons" \
  --manifest "./manifest.json"
```

Automatically generates 4 PNG sizes and updates manifest.json.

#### 3. Custom Colors

```bash
node skill/scripts/generate-icons.js generate \
  --icon "mdi:home" \
  --color "#ba3329" \
  --output "./icons"
```

Convert icons to your brand color (works best with single-color SVGs).

#### 4. Convert Local SVG

```bash
node skill/scripts/generate-icons.js convert \
  --input "./my-logo.svg" \
  --output "./icons" \
  --manifest "./manifest.json"
```

Convert your own SVG logo to Chrome Extension format.

#### 5. Batch Processing

Create a config file `icons-config.json`:

```json
{
  "projects": [
    {
      "name": "Calendar Extension",
      "icon": "mdi:calendar",
      "output": "./project-calendar/icons",
      "manifest": "./project-calendar/manifest.json"
    },
    {
      "name": "Music Extension",
      "icon": "mdi:music",
      "output": "./project-music/icons",
      "manifest": "./project-music/manifest.json",
      "color": "#ff0000"
    },
    {
      "name": "Local Logo",
      "input": "./my-logo.svg",
      "output": "./project-logo/icons",
      "manifest": "./project-logo/manifest.json"
    }
  ]
}
```

Batch generate:

```bash
node skill/scripts/generate-icons.js batch --config icons-config.json
```

## 📖 Documentation

### Command Options

#### search command

```bash
node skill/scripts/generate-icons.js search <keyword>
```

- `<keyword>`: Icon search keyword (e.g., "calendar", "music", "settings")

#### generate command

```bash
node skill/scripts/generate-icons.js generate [options]
```

**Options**:
- `--icon <id>`: Iconify icon ID (format: `prefix:name`, e.g., `mdi:home`) **(required)**
- `--output <dir>`: Output directory (default: `./icons`)
- `--manifest <path>`: manifest.json path (default: `./manifest.json`)
- `--color <hex>`: Hex color value (e.g., `#ff0000`, optional)
- `--sizes <sizes>`: Comma-separated size list (default: `16,32,48,128`)

#### convert command

```bash
node skill/scripts/generate-icons.js convert [options]
```

**Options**:
- `--input <file>`: Local SVG file path **(required)**
- Other options same as `generate` command

#### batch command

```bash
node skill/scripts/generate-icons.js batch --config <config-file>
```

**Options**:
- `--config <file>`: JSON configuration file path **(required)**

### Chrome Extension Icon Requirements

Chrome extensions require these icon sizes:

| Size | Usage | Required |
|------|-------|----------|
| **16x16** | Favicon, toolbar icon | Recommended |
| **32x32** | Windows taskbar | Recommended |
| **48x48** | Extension management page | ✅ **Required** |
| **128x128** | Chrome Web Store, installation dialog | ✅ **Required** |

**Format Requirements**:
- ✅ PNG (supported)
- ❌ SVG (not supported)
- ✅ Transparent backgrounds supported

### Manifest.json Configuration

The tool automatically creates or updates these fields in `manifest.json`:

```json
{
  "manifest_version": 3,
  "name": "My Extension",
  "version": "1.0.0",
  "icons": {
    "16": "icons/icon16.png",
    "32": "icons/icon32.png",
    "48": "icons/icon48.png",
    "128": "icons/icon128.png"
  }
}
```

If `action`, `browser_action`, or `page_action` exists, their `default_icon` will also be updated.

## 💡 Tips & Tricks

### 1. Choosing the Right Icon

- Use `search` command to preview icons first
- Click preview links to see icon details
- Simple, flat-style icons work best at small sizes

### 2. Color Customization

- Color feature works best with single-color SVG icons
- Complex gradients may not render perfectly
- Use 6-digit hex color codes (e.g., `#ba3329`)

### 3. Optimizing Icons

- Avoid overly complex SVGs (gradients, filters, etc.)
- Total PNG size should be < 100 KB
- Flat design style recommended

### 4. Batch Processing

- Create unified config for multiple extension projects
- Mix Iconify icons and local SVG files
- Set different colors for different projects

## 🔧 Troubleshooting

### Sharp Installation Fails

If `npm install` fails with Sharp errors:

**macOS**:
```bash
brew install vips
cd skill && npm install
```

**Ubuntu/Debian**:
```bash
sudo apt-get install libvips-dev
cd skill && npm install
```

**Windows**:
```bash
npm install --global windows-build-tools
cd skill && npm install
```

### API Request Failures

- Check your internet connection
- Script automatically retries 3 times
- 429 errors (rate limiting) will wait and retry

### Icon Quality Issues

- Try different icon styles
- Use simple designed icons
- Avoid SVGs with gradients and complex effects

## 📊 Performance Metrics

Based on comprehensive testing (32 test cases, 100% pass rate):

| Metric | Value |
|--------|-------|
| **Search Speed** | 0.8-1.2 seconds |
| **Single Icon** | 1.5-2.5 seconds |
| **Batch 4 Projects** | 2.26 seconds |
| **16x16 File** | ~300 bytes |
| **32x32 File** | ~550 bytes |
| **48x48 File** | ~800 bytes |
| **128x128 File** | ~1.5 KB |
| **Total Size** | ~3-4 KB |

## 🏗️ Project Structure

```
ChromeExtensionIconsSkill/
├── README.md                          # This document (Chinese)
├── README_EN.md                       # English documentation
├── LICENSE                            # MIT License
├── package.json                       # Project config
├── skill/                             # Core code
│   ├── SKILL.md                      # Skill integration doc
│   ├── package.json                  # Dependencies
│   ├── scripts/
│   │   └── generate-icons.js         # Main script (~400 lines)
│   └── examples/
│       └── usage.md                  # Detailed examples
├── plugin/                            # Plugin package
│   ├── package.json
│   └── .claude-plugin/
│       ├── plugin.json               # Plugin metadata
│       └── skills/                   # Skill symlink
└── tests/
    └── test-generate.sh              # Automated tests
```

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork this repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Development Guidelines

- Keep code clean and understandable
- Add appropriate comments
- Follow existing code style
- Add test cases

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details

## 🙏 Acknowledgments

- [Iconify](https://iconify.design/) - 275,000+ free open-source icons
- [Sharp](https://sharp.pixelplumbing.com/) - High-performance Node.js image library
- All contributors and users

## 📞 Contact

- **GitHub Issues**: [Submit an issue](https://github.com/Boulea7/ChromeExtensionIconsSkill/issues)
- **GitHub Discussions**: [Join the discussion](https://github.com/Boulea7/ChromeExtensionIconsSkill/discussions)
- **Repository**: https://github.com/Boulea7/ChromeExtensionIconsSkill

## 🔗 Related Links

- [Chrome Extension Development Docs](https://developer.chrome.com/docs/extensions/)
- [Chrome Extension Icons Guide](https://developer.chrome.com/docs/extensions/reference/manifest/icons)
- [Iconify Icon Library](https://iconify.design/)
- [Sharp Documentation](https://sharp.pixelplumbing.com/)

---

**Made with ❤️ for Chrome Extension Developers**

If this tool helps you, please give it a ⭐ Star!
