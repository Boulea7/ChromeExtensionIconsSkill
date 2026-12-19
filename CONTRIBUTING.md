# 参与 Chrome Extension Icons 开发

[生成脚本](skill/scripts/generate-icons.js) 是 CLI 和 Skill 共用的入口，直接运行 CommonJS 源码，无需构建。改参数时请同步检查 `parseArgs`、`showHelp`、`main` 和 `batchGenerate`，并更新 [Skill 说明](skill/SKILL.md)、[对话示例](skill/examples/usage.md) 和 [各语言 README](README.md)。涉及打包时请核对 [插件清单](plugin/.claude-plugin/plugin.json) 和插件目录下指向 `skill/` 的符号链接。

## 本地验证

使用 Node.js 22，在仓库根目录安装依赖并检查入口。[skill 的 test 脚本](skill/package.json) 只显示帮助，图像与清单需要单独验证。

```sh
npm install
node --check skill/scripts/generate-icons.js
npm test --workspace skill
```

以下命令在临时目录生成一张长方形 SVG，用来检查缩放和透明留白。它会打印输出目录，方便查看结果。

```sh
work="$(mktemp -d)" || exit 1
echo "$work"
echo '<svg xmlns="http://www.w3.org/2000/svg" width="80" height="40"><rect width="80" height="40" fill="#123456"/></svg>' > "$work/logo.svg"
node skill/scripts/generate-icons.js convert --input "$work/logo.svg" \
  --output "$work/icons" --manifest "$work/manifest.json"
cat "$work/manifest.json"
```

- 确认四张 PNG 的边长分别为 16、32、48、128 像素，矩形比例保持 2∶1，清单内路径均以 `icons/` 开头。
- 在临时清单中加入 `"action": {"default_title": "Demo"}`，给转换命令加上 `--sizes 16,48 --color "#ba3329"` 后重跑。确认两个图标映射只含新尺寸、标题保留、图片变色。旧的 PNG 可能仍留在目录里。
- 更改网络逻辑时，另测 README 中的搜索和下载示例。更改批处理时，在有效项目之前加一个输入文件不存在的项目，核对失败数和后续项目的输出。

## 提交变更

从 fork 创建分支，沿用现有代码风格和英文注释。提交前运行 `git diff --check`，检查是否误带生成文件或无关的锁文件改动。PR 中请写明操作系统、Node.js 版本、复现命令、预期与实际结果，以及未覆盖的场景。涉及渲染时可附 16 像素原图和清单差异。请遵守 [MIT 许可证](LICENSE)，使用第三方图标时注明来源与许可。
