# Chrome Extension Icons Skill

A Claude Code skill that automates icon generation for Chrome browser extensions. Searches 275,000+ free icons from Iconify, converts them to required PNG sizes, and updates your manifest.json automatically.

## Features

- 🔍 **Smart Search**: Automatically finds the best matching icon from Iconify's vast library
- 🎨 **Custom Colors**: Supports color customization for single-color SVG icons
- 📦 **Batch Processing**: Generate icons for multiple projects at once
- 🔄 **Local SVG Conversion**: Convert your own SVG files to Chrome-compatible formats
- ⚡ **Fast**: Uses Sharp for high-performance image processing
- 🤖 **Auto-updates**: Automatically updates manifest.json with correct icon paths

## Quick Start

### Installation

**Option 1: Symlink (Recommended for development)**
```bash
npm run deploy:skill
```

**Option 2: Direct copy**
```bash
npm run deploy:copy
```

### Usage

Once installed, simply ask Claude Code:

```
"I need a calendar icon for my Chrome extension"
```

Claude will automatically:
1. Search for relevant icons
2. Show you the best match (plus 4 alternatives)
3. Generate 4 PNG sizes (16x16, 32x32, 48x48, 128x128)
4. Update your manifest.json

## Manual Usage

You can also run the script directly:

### Search Icons
```bash
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js search "calendar"
```

### Generate Icons
```bash
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js generate \
  --icon "mdi:calendar" \
  --output "./icons" \
  --manifest "./manifest.json"
```

### Custom Color
```bash
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js generate \
  --icon "mdi:home" \
  --color "#ba3329" \
  --output "./icons"
```

### Convert Local SVG
```bash
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js convert \
  --input "./my-logo.svg" \
  --output "./icons" \
  --manifest "./manifest.json"
```

### Batch Generation
Create `icons-config.json`:
```json
{
  "projects": [
    {
      "name": "Project A",
      "icon": "mdi:calendar",
      "output": "./project-a/icons",
      "manifest": "./project-a/manifest.json"
    },
    {
      "name": "Project B",
      "icon": "mdi:music",
      "output": "./project-b/icons",
      "manifest": "./project-b/manifest.json",
      "color": "#ff0000"
    }
  ]
}
```

Run:
```bash
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js batch \
  --config icons-config.json
```

## Requirements

- Node.js >= 18.17.0
- npm, yarn, pnpm, or bun

## Chrome Extension Icon Requirements

Chrome extensions need these specific icon sizes:

- **16x16**: Favicon, toolbar icon
- **32x32**: Windows taskbar (recommended)
- **48x48**: Extension management page (**required**)
- **128x128**: Chrome Web Store, installation dialog (**required**)

Format: **PNG only** (SVG is not supported in manifest.json)

## Troubleshooting

### Sharp Installation Fails

**macOS:**
```bash
brew install vips
cd ~/.claude/skills/chrome-extension-icons && npm install
```

**Ubuntu/Debian:**
```bash
sudo apt-get install libvips-dev
cd ~/.claude/skills/chrome-extension-icons && npm install
```

**Windows:**
Usually works automatically. If it fails:
```bash
npm install --global windows-build-tools
```

### API Rate Limiting

The script automatically retries failed API requests with exponential backoff (up to 3 attempts).

## Technical Details

- **Icon Source**: [Iconify](https://iconify.design/) - 275,000+ free open-source icons
- **Image Processing**: [Sharp](https://sharp.pixelplumbing.com/) - High-performance Node.js image library
- **Package Managers**: Supports npm, yarn, pnpm, and bun

## License

MIT

## Contributing

Contributions welcome! Please feel free to submit a Pull Request.
