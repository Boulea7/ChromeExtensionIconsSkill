# Chrome Extension Icons

[简体中文](README.md) · [繁體中文](README_ZH-TW.md) · [English](README_EN.md) · 日本語 · [Русский](README_RU.md)

Iconify のアイコンや手元の SVG から、一辺が 16、32、48、128 ピクセルの正方形の PNG を生成します。CLI と Claude Code のスキルのどちらからでも、Chrome 拡張機能の `manifest.json` に画像の相対パスを書き込めます。

## インストールと動作確認

[Node.js](https://nodejs.org/) 22 と npm を用意します。以降の例はリポジトリのルートで実行してください。Sharp を読み込めない場合は、利用環境に合ったオプションの依存パッケージが npm でインストールされているか確認します。

```sh
git clone https://github.com/Boulea7/ChromeExtensionIconsSkill.git
cd ChromeExtensionIconsSkill
npm install
node skill/scripts/generate-icons.js help
```

### Iconify でカレンダーのアイコンを探す

`search` はネットワーク経由で検索し、最大 5 件のプレビューリンクを表示します。選んだアイコンの ID を `prefix:name` の形式で `generate` に渡します。この例では画像とマニフェストを `demo/` 以下に保存します。

```sh
node skill/scripts/generate-icons.js search calendar
node skill/scripts/generate-icons.js generate --icon mdi:calendar \
  --output demo/icons --manifest demo/manifest.json --color "#ba3329"
```

[`mdi:calendar`](https://icon-sets.iconify.design/mdi/calendar/) · **16 × 16** → **32 × 32** → **48 × 48** → **128 × 128**

### 手元の SVG を使う場合

`logo.svg` をリポジトリのルートに置きます。この例では Iconify に接続せず、前の例で作成した同名のファイルを上書きします。`--sizes` は既定の一覧を置き換えるため、追加する 256 ピクセル以外のサイズもすべて指定します。

```sh
node skill/scripts/generate-icons.js convert --input logo.svg \
  --output demo/icons --manifest demo/manifest.json --sizes 16,32,48,128,256
```

`generate` は `--color` を Iconify に渡します。`convert` は SVG の塗りの指定を `fill="none"` も含めて置き換えます。線の色は変わりません。多色のロゴでは、まずこのオプションを省いてください。

## 画像とマニフェストを確認する

**どちらのコマンドもマニフェストに書き込みます。** 既定の出力先は作業ディレクトリの `icons/` と `manifest.json` です。マニフェストがなければ Manifest V3 のひな形を作成します。既存のファイルでは `icons` 全体を置き換え、`action` があれば `action.default_icon` も設定します。カレンダーの例では次の内容が書き込まれます。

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

`demo/manifest.json` のあるディレクトリを基準に各画像を開けるか確認します。16 ピクセルの画像を原寸で確認したら、`chrome://extensions` でデベロッパー モードを有効にし、`demo/` を読み込むか再読み込みして、拡張機能のカードを確認します。[Chrome のアイコン仕様](https://developer.chrome.com/docs/extensions/reference/manifest/icons)

## 複数の拡張機能をまとめて処理する

以下を `batch.json` として保存し、`logo.svg` を用意します。相対パスの基準はコマンドの実行ディレクトリです。出力先とマニフェストはプロジェクトごとに分けてください。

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

途中で失敗しても次の項目に進みます。終了コードが 0 でも、集計の `Failed` 件数と各プロジェクトのファイルを確認してください。

## [Claude Code](https://code.claude.com/) で使う

macOS または Linux では、依存パッケージのインストール後にリポジトリのルートから個人用スキルへのリンクを作成できます。リンクの作成先が未使用であることを確認してください。

```sh
mkdir -p ~/.claude/skills
ln -s "$PWD/skill" ~/.claude/skills/chrome-extension-icons
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js help
```

> Chrome 拡張機能用にカレンダーのアイコンを探してください。まずプレビューを見せて、私が確認したら画像を demo/icons に保存し、demo/manifest.json を更新してください。

Claude がスキルを選択しない場合は、`chrome-extension-icons` と明示してください。プロジェクト単位で使うには、`skill/` の中身を拡張機能の `.claude/skills/chrome-extension-icons/` にコピーし、そこで `npm install` を実行します。

[SKILL.md](skill/SKILL.md) · [会話例](skill/examples/usage.md) · [Claude Code Skills](https://code.claude.com/docs/skills)

## ライセンスと謝辞

Boulea7 はコードを [MIT ライセンス](LICENSE) で公開しています。アイコン検索の [Iconify](https://iconify.design/)、画像処理の [Sharp](https://sharp.pixelplumbing.com/)、貢献者の皆さんに感謝します。公開前に、選んだアイコンセットのライセンスとクレジット表記の条件を別途確認してください。

- [Chrome Extensions](https://developer.chrome.com/docs/extensions/) · [Manifest V3](https://developer.chrome.com/docs/extensions/mv3/intro/) · [Chrome Web Store](https://chromewebstore.google.com/)
- [Material Design Icons](https://materialdesignicons.com/) · [Heroicons](https://heroicons.com/) · [Lucide](https://lucide.dev/)
- [貢献ガイド](CONTRIBUTING.md) · [Issues](https://github.com/Boulea7/ChromeExtensionIconsSkill/issues) · [Releases](https://github.com/Boulea7/ChromeExtensionIconsSkill/releases)

[![Star History](https://api.star-history.com/svg?repos=Boulea7/ChromeExtensionIconsSkill&type=Date)](https://star-history.com/#Boulea7/ChromeExtensionIconsSkill&Date)
