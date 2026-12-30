# Emacs.d — 模块化 Emacs 31.1 配置与雾雨魔理沙主题

[English](README.md) | 简体中文

一套轻量、模块化、原生优先的 **Emacs 29/30/31** 配置方案，面向 **全栈与 AI Agent 开发**（Python、FastAPI、LangGraph、SQL、TypeScript/React、Harness/Pytest 评测以及 Codex Vibe Coding 协同），并内置原创的 **雾雨魔理沙（Kirisame Marisa）** 暗色星辰主题与双端自适应启动页。

## 设计理念

- **原生优先、拒绝臃肿**：全面采用 Emacs 30/31 内置的 `use-package`、`project.el`、`eglot`、`flymake`、`treesit`、`which-key-mode`、`repeat-mode`、`pixel-scroll-precision-mode`、`savehist-mode`、`tab-bar-mode` 与轻度增强的 `dired`，彻底剔除过时重型插件。
- **Purcell 风格工程卫生**：`early-init.el` + `init.el` 双阶段冷启动优化、空闲 GC 回收、`no-littering` 缓存隔离、无头自检脚本 `./test-startup.sh`，以及三层本地隔离机制（`custom.el`、`init-preload-local.el`、`init-local.el`），方便跨机器共用同一份 Git 仓库。
- **雾雨魔理沙双端视觉体系**：原创 `marisa-theme.el`（魔法之森深夜 `#14151E` + 白围裙象牙白 `#F2EFE9` + 星光金 `#F4CF65` + 克制版八卦炉星彩）完整覆盖 GUI 与 24-bit TrueColor `emacs -nw`；GUI 下自动展示透明像素帽 PNG，终端下自动切换为 3 档自适应半块字符（`▀▄█`）彩色 Banner。

## 仓库目录结构

- `early-init.el` — 首帧渲染前关闭多余 GUI、抑制窗口隐式缩放、拉高启动期 GC 阈值
- `init.el` — 版本防御检查、ELPA/use-package 引导、空闲 GC 策略与按序模块加载
- `test-startup.sh` — 命令行无头启动自检脚本（支持 `./test-startup.sh` 与 `--offline`）
- `lisp/` — 14 个高内聚功能模块（`init-base`、`init-minibuffer`、`init-windows`、`init-editing`、`init-treesitter`、`init-corfu`、`init-eglot`、`init-python`、`init-web`、`init-http`、`init-git`、`init-org`、`init-ai`、`init-dashboard`），以及 `marisa-pixel-banner.el` 与本地配置 `.example` 模板
- `themes/marisa-theme.el` — 独立封装的雾雨魔理沙暗色主题（完整适配 Tree-sitter、Vertico、Corfu、Magit、Org、Dashboard、Vterm 与终端 ANSI 8 色）
- `banners/` — 魔理沙纯 ASCII 字符画、GUI 像素帽 PNG 及 24-bit 半块字符 `.ans` 预览文件
- `scripts/marisa_halfblock_gen.py` — 可复用的 Python 转换脚本，可将任意 PNG 转为 3 档自适应 24-bit 真彩色半块字符 Banner

## 快速开始（Arch Linux / WSL2）

### 1. 安装外部二进制与字体依赖

```bash
# 核心系统工具与中文字体（WSL2 下 GUI Emacs 显示中文必需）
sudo pacman -S --needed ripgrep fd git direnv cmake libvterm sqlite postgresql-libs noto-fonts-cjk
fc-cache -fv

# Python LSP 与异步格式化工具（通过 uv 全局隔离安装）
uv tool install basedpyright
uv tool install ruff

# 前端 TypeScript LSP 与 Prettier（通过 pnpm 全局安装）
pnpm add -g typescript typescript-language-server prettier
```

### 2. 克隆配置并初始化本机隔离文件

```bash
git clone https://github.com/xzco-o/marisa-emacs.d.git ~/.emacs.d
cd ~/.emacs.d

# 可选：配置本机代理、自定义 ELPA 镜像、字体或个性化覆盖（已加入 .gitignore）
cp lisp/init-preload-local.el.example lisp/init-preload-local.el
cp lisp/init-local.el.example lisp/init-local.el
```

### 3. 启动自检与安装 Tree-sitter 语法库

```bash
./test-startup.sh
```

首次打开 Emacs 后，执行一次 `M-x my/treesit-install-all` 即可自动编译安装原生 Tree-sitter 语法库（`python`、`typescript`、`tsx`、`javascript`、`json`、`css`、`bash`、`yaml`、`sql`）。

### 4. 终端真彩色配置（`emacs -nw` + `tmux`）

确保 `~/.zshrc` 中包含 `export COLORTERM=truecolor`，且 `~/.tmux.conf` 中包含：

```tmux
set -g default-terminal "tmux-256color"
set -ag terminal-overrides ",xterm-256color:RGB"
```

## 高频快捷键速查

| 功能分类 | 快捷键 | 命令 / 典型用法 |
| :--- | :--- | :--- |
| 检索与切换 | `C-x b` / `M-s r` / `M-s f` | `consult-buffer` / 全项目 `ripgrep` / `fd` 找文件 |
| 跨文件重构 | `M-s r` -> `C-.` `E` -> `r` -> `C-c C-c` | 搜索 -> 导出 grep -> `wgrep` 批量编辑并写回 |
| 瞬移与切窗 | `C-;` / `M-o` / `C-x o` | `avy` 全屏瞬移（`.` 隔空 `embark`）/ `ace-window` |
| 高效编辑 | `C-a` / `C-e` / `C-x u` / `M-i` | `mwim` 行首尾 / `vundo` 撤销树 / `symbol-overlay` |
| 多光标编辑 | `C->` / `C-<` / `C-c C-<` | `multiple-cursors` 向下 / 向上 / 全部标记同类 |
| LSP 与诊断 | `M-.` / `C-c e r` / `C-c e a` / `M-g f` | 跳定义 / 语义重命名 / 快速修复 / Flymake 列表 |
| Python 与评测 | `C-c t t` / `C-c t h` | 运行 `uv run pytest -q` / `evals/run_eval.py`（`M-g n` 跳错） |
| HTTP / SSE 联调 | `C-c C-r C-r` | 在 Org `:verb:` 块中发送 FastAPI HTTP/SSE 请求 |
| Git 与终端 | `C-x g` / `C-c v` | `magit-status`（Vibe Coding 逐块审查）/ `vterm` |
| Org 与 AI | `C-c a` / `C-c c` / `C-c l` / `C-c g s` | Agenda / 捕获（`w`/`b`/`s`）/ 源码锚点 / `gptel-send` |

## 自定义魔理沙半块字符 Banner

如需用自己的 PNG 图片重新生成 3 档自适应终端 Banner（`large: 60x17`、`medium: 46x13`、`compact: 32x9`）：

```bash
python3 scripts/marisa_halfblock_gen.py path/to/your-image.png \
  --widths 60,46,32 --bg "#14151E" \
  --out-el lisp/marisa-pixel-banner.el \
  --out-ans banners/marisa-halfblock.ans

# 直接在 zsh/tmux 中预览真彩色渲染效果
cat banners/marisa-halfblock.ans
```

## 常见问题排查

- **启动报错定位**：运行 `./test-startup.sh` 或 `emacs --debug-init` 查看完整调用栈。
- **排查启动耗时**：在 Emacs 中执行 `M-x use-package-report` 查看各包加载时间。
- **MELPA 拉包 404**：本地旧缓存过期所致，执行 `rm -rf ~/.emacs.d/elpa/archives && ./test-startup.sh` 刷新索引。
- **LSP 或虚拟环境未生效**：执行 `M-x eglot-events-buffer` 与 `M-x envrc-reload`（确认已在项目目录运行过 `direnv allow`）。
- **Tree-sitter 高亮缺失**：执行 `M-: (treesit-ready-p 'python)` 检查，返回 `nil` 时运行 `M-x my/treesit-install-all`。
