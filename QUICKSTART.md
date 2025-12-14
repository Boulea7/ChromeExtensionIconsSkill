# Chrome Extension Icons Skill - Quick Start

## 🎉 Installation Complete!

Your Chrome Extension Icons skill has been successfully installed and is ready to use.

## ✅ Verified Features

All features have been tested and verified working:

1. ✅ **Icon Search** - Search 275,000+ free icons from Iconify
2. ✅ **Icon Generation** - Download and convert to PNG (16x16, 32x32, 48x48, 128x128)
3. ✅ **Local SVG Conversion** - Convert your own SVG files
4. ✅ **Batch Processing** - Generate icons for multiple projects at once
5. ✅ **Custom Colors** - Apply custom colors to icons
6. ✅ **Automatic manifest.json Updates** - Automatically configure your extension manifest

## 🚀 How to Use

Simply ask Claude Code in natural language:

```
"I need a calendar icon for my Chrome extension"
"Generate a music icon for my browser extension"
"Convert my logo.svg to Chrome extension icons"
"Add icons to my extension with custom color #ba3329"
```

Claude will automatically:
1. Search for the best matching icon
2. Show you a preview link
3. Generate 4 PNG files in the required sizes
4. Update your manifest.json

## 📁 Project Location

```
/Users/jialinli/chrome-extension-icons-skill/
├── skill/                  # Skill source code
│   ├── SKILL.md           # Skill documentation
│   ├── scripts/
│   │   └── generate-icons.js
│   ├── examples/
│   │   └── usage.md
│   └── package.json
├── plugin/                 # Plugin package
├── tests/                  # Test scripts
└── README.md              # Project documentation
```

## 🔧 Manual Usage (Optional)

You can also run the script directly:

### Search
```bash
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js search "calendar"
```

### Generate
```bash
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js generate \
  --icon "mdi:calendar" \
  --output "./icons" \
  --manifest "./manifest.json"
```

### With Color
```bash
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js generate \
  --icon "mdi:home" \
  --color "#ba3329"
```

### Convert Local SVG
```bash
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js convert \
  --input "./logo.svg" \
  --output "./icons"
```

### Batch Generation
```bash
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js batch \
  --config batch-config.json
```

## 🧪 Run Tests

To verify everything is working:

```bash
cd /Users/jialinli/chrome-extension-icons-skill
bash tests/test-generate.sh
```

## 📚 Documentation

- **Skill Documentation**: `skill/SKILL.md`
- **Usage Examples**: `skill/examples/usage.md`
- **Project README**: `README.md`

## 🌟 Features Summary

| Feature | Status | Description |
|---------|--------|-------------|
| Icon Search | ✅ | Search 275,000+ icons from Iconify |
| Auto-Generate | ✅ | 4 PNG sizes (16/32/48/128 px) |
| Custom Colors | ✅ | Apply brand colors to icons |
| Local SVG | ✅ | Convert your own SVG files |
| Batch Mode | ✅ | Process multiple projects |
| manifest.json | ✅ | Auto-update configuration |
| Preview Links | ✅ | See icons before generation |
| Alternatives | ✅ | Show top 5 options |

## 💡 Tips

1. **Preview first**: Always check the preview link before generating
2. **Simple is better**: Simple icons work best for small sizes
3. **Color works best on single-color icons**: Complex gradients may not render well
4. **File sizes**: Typical total size is 10-20 KB for all 4 files
5. **Alternatives**: Ask to see alternatives if you don't like the first result

## 🆘 Troubleshooting

If you encounter issues:

1. **Sharp installation fails**:
   ```bash
   brew install vips  # macOS
   cd ~/.claude/skills/chrome-extension-icons && npm install
   ```

2. **Permission errors**:
   ```bash
   chmod 755 icons/
   chmod 644 icons/*.png
   ```

3. **API timeout**: Wait a moment and try again

## 🎯 Next Steps

1. Try it out with a simple request:
   ```
   "I need a star icon for my Chrome extension"
   ```

2. Check the generated files:
   ```bash
   ls -lh icons/
   cat manifest.json
   ```

3. View the icon in your extension by loading it in Chrome:
   - Open `chrome://extensions/`
   - Enable "Developer mode"
   - Click "Load unpacked"
   - Select your extension directory

## 🚀 Ready to Use!

Your skill is now active and ready to help with Chrome extension icon generation.

Just ask Claude Code naturally, and it will automatically use this skill when you mention extension icons!
