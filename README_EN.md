# Chrome Extension Icons

[简体中文](README.md) · [繁體中文](README_ZH-TW.md) · English · [日本語](README_JA.md) · [Русский](README_RU.md)

Turn an Iconify icon or a local SVG into square PNGs at 16, 32, 48 and 128 pixels. The CLI and Claude Code skill write the relative paths into your Chrome extension’s `manifest.json`.

## Install and try it

Use [Node.js](https://nodejs.org/) 22 and npm. Run the examples from the repository root. If Sharp fails to load, check that npm installed the optional dependencies for your platform.

```sh
git clone https://github.com/Boulea7/ChromeExtensionIconsSkill.git
cd ChromeExtensionIconsSkill
npm install
node skill/scripts/generate-icons.js help
```

### Pick a calendar icon from Iconify

`search` requires a network connection and shows up to five preview links. Pass the chosen `prefix:name` to `generate`. This example keeps both the images and the manifest under `demo/`.

```sh
node skill/scripts/generate-icons.js search calendar
node skill/scripts/generate-icons.js generate --icon mdi:calendar \
  --output demo/icons --manifest demo/manifest.json --color "#ba3329"
```

[`mdi:calendar`](https://icon-sets.iconify.design/mdi/calendar/) · **16 × 16** → **32 × 32** → **48 × 48** → **128 × 128**

### Use a local SVG instead

Place `logo.svg` in the repository root. This example runs without contacting Iconify and overwrites files with the same names from the calendar example. The `--sizes` list replaces the defaults, so include every size you want to keep alongside the extra 256 px image.

```sh
node skill/scripts/generate-icons.js convert --input logo.svg \
  --output demo/icons --manifest demo/manifest.json --sizes 16,32,48,128,256
```

`generate` passes `--color` to Iconify. For local files, `convert` rewrites matching SVG fills, including `fill="none"`, and leaves strokes alone. Try multicolor logos without this option first.

## Check the images and manifest

**Both commands write the manifest.** Paths default to `icons/` and `manifest.json` in the working directory. The tool creates a Manifest V3 starter file if needed. In an existing manifest it replaces the entire `icons` map and sets `action.default_icon` if `action` exists. The calendar example produces this fragment.

```json
{
  "icons": {
    "16": "icons/icon16.png",
    "32": "icons/icon32.png",
    "48": "icons/icon48.png",
    "128": "icons/icon128.png"
  }
}
```

Check that each path in `demo/manifest.json` resolves from the manifest directory. Inspect the 16 px icon at actual size, then enable Developer mode at `chrome://extensions`, load or reload `demo/` as an unpacked extension and check its card. [Chrome icon reference](https://developer.chrome.com/docs/extensions/reference/manifest/icons)

## Process several extensions

Save this as `batch.json` and supply `logo.svg`. Paths resolve from the working directory. Give each project its own output directory and manifest.

```json
{
  "projects": [
    { "name": "Calendar", "icon": "mdi:calendar", "output": "calendar/icons", "manifest": "calendar/manifest.json" },
    { "name": "Notes", "input": "logo.svg", "output": "notes/icons", "manifest": "notes/manifest.json", "sizes": [16, 32, 48, 128] }
  ]
}
```

```sh
node skill/scripts/generate-icons.js batch --config batch.json
```

The batch continues after individual failures. Check the `Failed` count and each project’s files even when the process exits with code zero.

## [Claude Code](https://code.claude.com/) skill

On macOS or Linux, install dependencies first, then link the personal skill from the repository root. Make sure the destination is unused.

```sh
mkdir -p ~/.claude/skills
ln -s "$PWD/skill" ~/.claude/skills/chrome-extension-icons
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js help
```

> Find a calendar icon for my Chrome extension. Show me a preview first. Once I confirm, save the icons in demo/icons and update demo/manifest.json.

If Claude misses the skill, mention `chrome-extension-icons` by name. For a project installation, copy the contents of `skill/` into the extension’s `.claude/skills/chrome-extension-icons/` and run `npm install` there.

[SKILL.md](skill/SKILL.md) · [Example conversations](skill/examples/usage.md) · [Claude Code Skills](https://code.claude.com/docs/skills)

## License and credits

Boulea7 distributes the code under the [MIT license](LICENSE). Thanks to [Iconify](https://iconify.design/) for icon search, [Sharp](https://sharp.pixelplumbing.com/) for image processing and everyone who contributed. Check the selected icon set’s own license and attribution requirements before publishing.

- [Chrome Extensions](https://developer.chrome.com/docs/extensions/) · [Manifest V3](https://developer.chrome.com/docs/extensions/mv3/intro/) · [Chrome Web Store](https://chromewebstore.google.com/)
- [Material Design Icons](https://materialdesignicons.com/) · [Heroicons](https://heroicons.com/) · [Lucide](https://lucide.dev/)
- [Contributing](CONTRIBUTING.md) · [Issues](https://github.com/Boulea7/ChromeExtensionIconsSkill/issues) · [Releases](https://github.com/Boulea7/ChromeExtensionIconsSkill/releases)

[![Star History](https://api.star-history.com/svg?repos=Boulea7/ChromeExtensionIconsSkill&type=Date)](https://star-history.com/#Boulea7/ChromeExtensionIconsSkill&Date)
