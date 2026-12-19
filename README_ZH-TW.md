# Chrome Extension Icons

[简体中文](README.md) · 繁體中文 · [English](README_EN.md) · [日本語](README_JA.md) · [Русский](README_RU.md)

從 Iconify 挑選圖示，或使用自己的 SVG。透過命令列或 Claude Code Skill，產生邊長為 16、32、48、128 像素的正方形 PNG，並將相對路徑寫入 Chrome 擴充功能的 `manifest.json`。

## 安裝與試用

準備 [Node.js](https://nodejs.org/) 22 和 npm。以下指令都在專案根目錄執行。若無法載入 Sharp，請確認 npm 已安裝適用於目前平台的選用相依套件。

```sh
git clone https://github.com/Boulea7/ChromeExtensionIconsSkill.git
cd ChromeExtensionIconsSkill
npm install
node skill/scripts/generate-icons.js help
```

### 從 Iconify 挑選日曆圖示

`search` 需要網路連線，最多列出 5 個預覽連結。選好後，將 `前綴:名稱` 傳給 `generate`。範例將圖片和資訊清單都放在 `demo/` 下。

```sh
node skill/scripts/generate-icons.js search calendar
node skill/scripts/generate-icons.js generate --icon mdi:calendar \
  --output demo/icons --manifest demo/manifest.json --color "#ba3329"
```

[`mdi:calendar`](https://icon-sets.iconify.design/mdi/calendar/) · **16 × 16** → **32 × 32** → **48 × 48** → **128 × 128**

### 改用本機 SVG

將 `logo.svg` 放在專案根目錄。此範例不需連線到 Iconify，會覆寫上例的同名檔案。`--sizes` 會取代整組尺寸，這裡多產生一張 256 像素的圖。

```sh
node skill/scripts/generate-icons.js convert --input logo.svg \
  --output demo/icons --manifest demo/manifest.json --sizes 16,32,48,128,256
```

`generate` 將 `--color` 傳給 Iconify。`convert` 直接取代 SVG 中符合條件的填色，連 `fill="none"` 也會改，描邊則維持原樣。多色標誌建議先省略此參數。

## 檢查檔案與資訊清單

**兩個指令都會寫入資訊清單。** 預設路徑為目前目錄下的 `icons/` 和 `manifest.json`。若找不到資訊清單，工具會建立 Manifest V3 範本。若檔案已存在，工具會取代整個 `icons` 欄位，有 `action` 時也會更新 `action.default_icon`。以下節錄日曆範例的資訊清單。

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

開啟 `demo/manifest.json`，確認從清單所在目錄能沿各條路徑找到圖片。以原尺寸檢視 16 像素圖示是否清晰，再到 `chrome://extensions` 開啟開發人員模式，載入或重新載入 `demo/`，檢查擴充功能卡片。[Chrome 圖示規範](https://developer.chrome.com/docs/extensions/reference/manifest/icons)

## 批次處理多個擴充功能

將以下內容存成 `batch.json`，並備妥 `logo.svg`。相對路徑以執行指令的目錄為準。請為各專案指定不同的輸出目錄和資訊清單。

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

若有項目失敗，程式會繼續處理下一項。即使結束代碼為零，也要檢查摘要中的 `Failed` 數量及各專案的檔案。

## 在 [Claude Code](https://code.claude.com/) 中使用

在 macOS 或 Linux 上安裝相依套件後，可從專案根目錄建立個人 Skill 的符號連結。請先確認目標路徑尚未使用。

```sh
mkdir -p ~/.claude/skills
ln -s "$PWD/skill" ~/.claude/skills/chrome-extension-icons
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js help
```

> 請為我的 Chrome 擴充功能找一個日曆圖示。先讓我看預覽，確認後將圖示存到 demo/icons，更新 demo/manifest.json。

若 Claude 沒有選用這個 Skill，請直接指名 `chrome-extension-icons`。也可以將 `skill/` 的內容複製到擴充功能專案的 `.claude/skills/chrome-extension-icons/`，並在該目錄執行 `npm install`。

[SKILL.md](skill/SKILL.md) · [對話範例](skill/examples/usage.md) · [Claude Code Skills](https://code.claude.com/docs/skills)

## 授權與致謝

Boulea7 以 [MIT 授權條款](LICENSE) 釋出程式碼。感謝 [Iconify](https://iconify.design/) 提供圖示搜尋、[Sharp](https://sharp.pixelplumbing.com/) 提供影像處理功能，也謝謝所有貢獻者。發布前請另行確認所選圖示集的授權與署名要求。

- [Chrome Extensions](https://developer.chrome.com/docs/extensions/) · [Manifest V3](https://developer.chrome.com/docs/extensions/mv3/intro/) · [Chrome Web Store](https://chromewebstore.google.com/)
- [Material Design Icons](https://materialdesignicons.com/) · [Heroicons](https://heroicons.com/) · [Lucide](https://lucide.dev/)
- [貢獻指南](CONTRIBUTING.md) · [Issues](https://github.com/Boulea7/ChromeExtensionIconsSkill/issues) · [Releases](https://github.com/Boulea7/ChromeExtensionIconsSkill/releases)

[![Star History](https://api.star-history.com/svg?repos=Boulea7/ChromeExtensionIconsSkill&type=Date)](https://star-history.com/#Boulea7/ChromeExtensionIconsSkill&Date)
