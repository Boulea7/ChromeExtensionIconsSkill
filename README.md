# Chrome Extension Icons

简体中文 · [繁體中文](README_ZH-TW.md) · [English](README_EN.md) · [日本語](README_JA.md) · [Русский](README_RU.md)

从 Iconify 选一个图标，或用自己的 SVG。命令行工具和 Claude Code Skill 都能生成 16、32、48、128 像素的正方形 PNG，并把相对路径写入 Chrome 扩展的 `manifest.json`。

## 安装与试用

准备 [Node.js](https://nodejs.org/) 22 和 npm。以下命令在仓库根目录执行。若 Sharp 加载失败，请检查 npm 是否安装了当前平台的可选依赖。

```sh
git clone https://github.com/Boulea7/ChromeExtensionIconsSkill.git
cd ChromeExtensionIconsSkill
npm install
node skill/scripts/generate-icons.js help
```

### 从 Iconify 选日历图标

`search` 需要联网，最多显示 5 个预览链接。选好后把 `前缀:名称` 传给 `generate`。示例把图片和清单都放在 `demo/` 下。

```sh
node skill/scripts/generate-icons.js search calendar
node skill/scripts/generate-icons.js generate --icon mdi:calendar \
  --output demo/icons --manifest demo/manifest.json --color "#ba3329"
```

[`mdi:calendar`](https://icon-sets.iconify.design/mdi/calendar/) · **16 × 16** → **32 × 32** → **48 × 48** → **128 × 128**

### 改用本地 SVG

把 `logo.svg` 放在仓库根目录。此示例无需访问 Iconify，会覆盖上例的同名文件。`--sizes` 替换整组尺寸，这里额外保留一张 256 像素的图。

```sh
node skill/scripts/generate-icons.js convert --input logo.svg \
  --output demo/icons --manifest demo/manifest.json --sizes 16,32,48,128,256
```

`generate` 把 `--color` 传给 Iconify。`convert` 直接替换 SVG 中匹配的填充色，连 `fill="none"` 也会改，描边则保持不变。多色标志建议先省略此参数。

## 核对文件与清单

**两个命令都会写清单。** 省略路径时，默认写入当前目录下的 `icons/` 和 `manifest.json`。清单不存在时会创建 Manifest V3 模板。已有清单的 `icons` 会整体替换，若有 `action`，还会更新 `action.default_icon`。日历示例的清单片段如下。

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

打开 `demo/manifest.json`，确认每条路径相对清单都能找到图片。按原尺寸查看 16 像素图标是否清晰，再到 `chrome://extensions` 开启开发者模式，加载或重新加载 `demo/`，检查扩展卡片。[Chrome 图标规范](https://developer.chrome.com/docs/extensions/reference/manifest/icons)

## 批量处理多个扩展

把以下内容保存为 `batch.json`，并备好 `logo.svg`。相对路径以运行命令的目录为准。为各项目分别指定输出目录和清单。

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

脚本会跳过失败项继续处理。即使退出码为零，也要检查摘要中的 `Failed` 数量和每个项目的文件。

## 在 [Claude Code](https://code.claude.com/) 中使用

在 macOS 或 Linux 上，安装依赖后可从仓库根目录创建个人 Skill 链接。先确认目标路径尚未使用。

```sh
mkdir -p ~/.claude/skills
ln -s "$PWD/skill" ~/.claude/skills/chrome-extension-icons
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js help
```

> 请给我的 Chrome 扩展找一个日历图标。先给我看预览，确认后把图标写入 demo/icons，更新 demo/manifest.json。

如果 Claude 没有选用它，请明确提到 `chrome-extension-icons`。也可以把 `skill/` 的内容复制到扩展项目的 `.claude/skills/chrome-extension-icons/`，在该目录运行 `npm install`。

[SKILL.md](skill/SKILL.md) · [对话示例](skill/examples/usage.md) · [Claude Code Skills](https://code.claude.com/docs/skills)

## 许可与致谢

代码由 Boulea7 按 [MIT 许可证](LICENSE) 发布。感谢 [Iconify](https://iconify.design/) 提供图标检索、[Sharp](https://sharp.pixelplumbing.com/) 提供图像处理能力，以及所有贡献者的支持。发布前请单独核对所选图标集的许可和署名要求。

- [Chrome Extensions](https://developer.chrome.com/docs/extensions/) · [Manifest V3](https://developer.chrome.com/docs/extensions/mv3/intro/) · [Chrome Web Store](https://chromewebstore.google.com/)
- [Material Design Icons](https://materialdesignicons.com/) · [Heroicons](https://heroicons.com/) · [Lucide](https://lucide.dev/)
- [贡献指南](CONTRIBUTING.md) · [Issues](https://github.com/Boulea7/ChromeExtensionIconsSkill/issues) · [Releases](https://github.com/Boulea7/ChromeExtensionIconsSkill/releases)

[![Star History](https://api.star-history.com/svg?repos=Boulea7/ChromeExtensionIconsSkill&type=Date)](https://star-history.com/#Boulea7/ChromeExtensionIconsSkill&Date)
