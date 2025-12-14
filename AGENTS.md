# Chrome Extension Icons Skill - 项目说明

## 功能描述

这是一个 Claude Code skill，用于自动化 Chrome 浏览器扩展的图标生成流程。

### 核心功能

- **图标搜索**: 从 Iconify 的 275,000+ 免费图标中搜索
- **自动生成**: 生成 Chrome 要求的 4 个尺寸（16x16, 32x32, 48x48, 128x128）PNG 文件
- **颜色定制**: 支持自定义品牌颜色
- **本地转换**: 转换用户自己的 SVG 文件
- **批量处理**: 一次性处理多个项目
- **自动配置**: 智能更新 manifest.json 中的 icons 配置

## 技术架构

### 核心脚本

`skill/scripts/generate-icons.js` (~400行)

包含以下模块：
- 图标搜索模块（Iconify API）
- SVG 下载模块
- 图像转换模块（Sharp）
- Manifest 更新模块
- 批量处理模块
- CLI 接口

### 依赖

- **sharp@0.33.5**: 高性能图像处理库
- **Node.js >= 18.17.0**: 运行时要求

## 使用方法

### 部署到 Claude Code

```bash
# 符号链接方式（推荐，便于开发）
npm run deploy:skill

# 或直接复制
npm run deploy:copy
```

### 命令行使用

#### 搜索图标
```bash
node skill/scripts/generate-icons.js search "calendar"
```

#### 生成图标
```bash
node skill/scripts/generate-icons.js generate \
  --icon "mdi:calendar" \
  --output "./icons" \
  --manifest "./manifest.json"
```

#### 自定义颜色
```bash
node skill/scripts/generate-icons.js generate \
  --icon "mdi:home" \
  --color "#ba3329"
```

#### 转换本地 SVG
```bash
node skill/scripts/generate-icons.js convert \
  --input "./logo.svg" \
  --output "./icons" \
  --manifest "./manifest.json"
```

#### 批量处理
```bash
node skill/scripts/generate-icons.js batch \
  --config "./icons-config.json"
```

## 参数说明

### search 命令
- `<keyword>`: 搜索关键词

### generate 命令
- `--icon <id>`: Iconify 图标 ID（格式：`prefix:name`，如 `mdi:home`）
- `--output <dir>`: 输出目录（默认：`./icons`）
- `--manifest <path>`: manifest.json 路径（默认：`./manifest.json`）
- `--color <hex>`: Hex 颜色值（如 `#ff0000`）
- `--sizes <sizes>`: 逗号分隔的尺寸列表（默认：`16,32,48,128`）

### convert 命令
- `--input <svg>`: 本地 SVG 文件路径
- 其他参数同 `generate`

### batch 命令
- `--config <json>`: JSON 配置文件路径

配置文件格式：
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
      "input": "./logo.svg",
      "output": "./project-b/icons",
      "manifest": "./project-b/manifest.json",
      "color": "#ff0000"
    }
  ]
}
```

## 返回值说明

### CLI 模式
- 成功：输出日志信息，exit code 0
- 失败：输出错误信息，exit code 非 0

### 模块导出
脚本底部导出以下函数供外部调用：
- `searchIcons(keyword, limit)`
- `downloadIcon(iconId, color)`
- `convertToPng(svgBuffer, sizes, outputDir, baseName, color)`
- `updateManifest(manifestPath, iconDir, sizes, baseName)`
- `generateFromIconify(options)`
- `convertLocalSvg(options)`
- `batchGenerate(configPath)`

## 项目结构

```
chrome-extension-icons-skill/
├── skill/                     # Skill 源代码
│   ├── SKILL.md              # Skill 主文档
│   ├── scripts/
│   │   └── generate-icons.js # 核心脚本
│   ├── examples/
│   │   └── usage.md          # 使用示例
│   └── package.json          # 依赖配置
├── plugin/                    # 插件打包
│   └── .claude-plugin/
│       ├── plugin.json       # 插件元数据
│       └── skills/           # 符号链接
├── tests/
│   └── test-generate.sh      # 测试脚本
├── README.md                  # 项目文档
├── QUICKSTART.md             # 快速开始
├── TEST_REPORT.md            # 测试报告
├── PUBLISHING_GUIDE.md       # 发布指南
└── CHANGELOG.md              # 更新日志
```

## Claude Code Skill 规范

### SKILL.md 格式

YAML frontmatter 必需字段：
- `name`: skill 名称（小写，连字符）
- `description`: 描述（包含触发短语）
- `allowed-tools`: 允许使用的工具列表
- `version`: 版本号

### 触发短语

skill 在以下场景自动激活：
- 用户提到 "extension icon"
- 用户提到 "browser extension icon"
- 用户提到 "chrome icon"
- 用户提到 "add icon to extension"
- 用户提到 "generate icon for extension"
- 用户在处理 Chrome extension manifest.json 的 icon 配置

## 开发指南

### 运行测试

```bash
# 完整测试套件
bash tests/test-generate.sh

# 手动测试单个功能
node skill/scripts/generate-icons.js search "test"
node skill/scripts/generate-icons.js generate --icon "mdi:star" --output "./test-icons"
```

### 代码质量

- 遵循 JavaScript 标准规范
- 完善的错误处理和输入校验
- 自动重试机制（网络错误）
- 详细的日志输出

### 贡献指南

1. Fork 项目
2. 创建功能分支
3. 编写测试
4. 提交 Pull Request

## 已知限制

1. **复杂 SVG 渲染**: 渐变、滤镜等复杂特性可能失真，建议使用简单风格图标
2. **Sharp 依赖**: macOS 需要安装 libvips（`brew install vips`）
3. **Node 版本**: 需要 Node.js >= 18.17.0（sharp@0.33.5 要求）

## 待办事项

- [ ] 增加 CI/CD 流程
- [ ] 添加单元测试
- [ ] 支持更多图标尺寸（24x24, 256x256）
- [ ] 图标预览功能（ASCII art）
- [ ] 缓存搜索结果
- [ ] Web 界面

## 许可证

MIT License - 详见 [LICENSE](LICENSE) 文件

## 链接

- GitHub: https://github.com/Boulea7/ChromeExtensionIconsSkill
- Issues: https://github.com/Boulea7/ChromeExtensionIconsSkill/issues
- Iconify: https://iconify.design/
- Sharp: https://sharp.pixelplumbing.com/
