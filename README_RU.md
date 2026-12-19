# Chrome Extension Icons

[简体中文](README.md) · [繁體中文](README_ZH-TW.md) · [English](README_EN.md) · [日本語](README_JA.md) · Русский

Выберите значок в Iconify или возьмите свой SVG. Утилита и навык Claude Code создают квадратные PNG со стороной 16, 32, 48 и 128 пикселей и записывают относительные пути к ним в `manifest.json` расширения Chrome.

## Установка и первый запуск

Понадобятся [Node.js](https://nodejs.org/) 22 и npm. Выполняйте команды из корня репозитория. Если Sharp не загружается, проверьте, установил ли npm необязательные зависимости для вашей платформы.

```sh
git clone https://github.com/Boulea7/ChromeExtensionIconsSkill.git
cd ChromeExtensionIconsSkill
npm install
node skill/scripts/generate-icons.js help
```

### Значок календаря из Iconify

Команда `search` обращается к сети и выводит до пяти ссылок для предпросмотра. Передайте выбранный идентификатор в формате `prefix:name` команде `generate`. В этом примере изображения и манифест сохраняются в каталоге `demo/`.

```sh
node skill/scripts/generate-icons.js search calendar
node skill/scripts/generate-icons.js generate --icon mdi:calendar \
  --output demo/icons --manifest demo/manifest.json --color "#ba3329"
```

[`mdi:calendar`](https://icon-sets.iconify.design/mdi/calendar/) · **16 × 16** → **32 × 32** → **48 × 48** → **128 × 128**

### Локальный SVG

Положите `logo.svg` в корень репозитория. Команда работает без обращения к Iconify и перезапишет одноимённые файлы из предыдущего примера. Параметр `--sizes` заменяет весь список размеров, поэтому вместе с новым размером 256 пикселей укажите и остальные.

```sh
node skill/scripts/generate-icons.js convert --input logo.svg \
  --output demo/icons --manifest demo/manifest.json --sizes 16,32,48,128,256
```

Команда `generate` передаёт значение `--color` в Iconify. Команда `convert` заменяет заливку в SVG, включая `fill="none"`, и сохраняет цвет обводки. Для многоцветных логотипов сначала попробуйте обойтись без этого параметра.

## Проверка изображений и манифеста

**Обе команды записывают манифест.** По умолчанию используются `icons/` и `manifest.json` в рабочем каталоге. Если манифеста нет, утилита создаёт шаблон Manifest V3. В существующем файле она целиком заменяет `icons` и задаёт `action.default_icon`, если есть раздел `action`. Вот фрагмент манифеста из примера с календарём.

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

Проверьте пути к изображениям относительно каталога, где лежит `demo/manifest.json`. Посмотрите на значок размером 16 пикселей в масштабе 100 %. Включите режим разработчика на странице `chrome://extensions`, загрузите распакованное расширение из `demo/` или перезагрузите его и проверьте карточку расширения. [Значки в Chrome](https://developer.chrome.com/docs/extensions/reference/manifest/icons)

## Обработка нескольких расширений

Сохраните этот пример в `batch.json` и подготовьте `logo.svg`. Пути отсчитываются от рабочего каталога. Укажите отдельные каталог вывода и манифест для каждого проекта.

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

После ошибки утилита переходит к следующему проекту. Даже при нулевом коде выхода проверьте число ошибок в строке `Failed` и файлы каждого проекта.

## Навык для [Claude Code](https://code.claude.com/)

В macOS и Linux после установки зависимостей создайте символическую ссылку на навык из корня репозитория. Убедитесь, что путь для ссылки свободен.

```sh
mkdir -p ~/.claude/skills
ln -s "$PWD/skill" ~/.claude/skills/chrome-extension-icons
node ~/.claude/skills/chrome-extension-icons/scripts/generate-icons.js help
```

> Подбери значок календаря для моего расширения Chrome. Сначала покажи мне эскиз. После моего подтверждения сохрани значки в demo/icons и обнови demo/manifest.json.

Если Claude не выбрал навык, укажите его имя `chrome-extension-icons` в запросе. Для установки в отдельном проекте скопируйте содержимое `skill/` в `.claude/skills/chrome-extension-icons/` внутри проекта расширения и выполните там `npm install`.

[SKILL.md](skill/SKILL.md) · [Примеры диалогов](skill/examples/usage.md) · [Claude Code Skills](https://code.claude.com/docs/skills)

## Лицензия и благодарности

Boulea7 распространяет код по [лицензии MIT](LICENSE). Спасибо [Iconify](https://iconify.design/) за поиск значков, [Sharp](https://sharp.pixelplumbing.com/) за обработку изображений и всем участникам проекта за помощь. Перед публикацией отдельно проверьте лицензию выбранного набора значков и требования к указанию авторства.

- [Chrome Extensions](https://developer.chrome.com/docs/extensions/) · [Manifest V3](https://developer.chrome.com/docs/extensions/mv3/intro/) · [Chrome Web Store](https://chromewebstore.google.com/)
- [Material Design Icons](https://materialdesignicons.com/) · [Heroicons](https://heroicons.com/) · [Lucide](https://lucide.dev/)
- [Как внести вклад](CONTRIBUTING.md) · [Issues](https://github.com/Boulea7/ChromeExtensionIconsSkill/issues) · [Releases](https://github.com/Boulea7/ChromeExtensionIconsSkill/releases)

[![Star History](https://api.star-history.com/svg?repos=Boulea7/ChromeExtensionIconsSkill&type=Date)](https://star-history.com/#Boulea7/ChromeExtensionIconsSkill&Date)
