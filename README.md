# Emacs.d — Modular Emacs 31.1 Config & Kirisame Marisa Theme

English | [简体中文](README.zh-CN.md)

A lightweight, modular, native-first **Emacs 29/30/31** configuration tailored for **Full-Stack & AI Agent development** (Python, FastAPI, LangGraph, SQL, TypeScript/React, Harness/Pytest, and Vibe Coding with Codex), paired with a custom **Kirisame Marisa (雾雨魔理沙)** dark theme and responsive GUI / terminal (`emacs -nw`) dashboard.

## Design Philosophy

- **Native-First & Anti-Bloat**: Uses Emacs 30/31 built-in `use-package`, `project.el`, `eglot`, `flymake`, `treesit`, `which-key-mode`, `repeat-mode`, `pixel-scroll-precision-mode`, `savehist-mode`, `tab-bar-mode`, and enhanced `dired` instead of heavy legacy stacks.
- **Purcell-Style Engineering Hygiene**: Two-phase startup (`early-init.el` + `init.el`), idle GC recovery, `no-littering` cache isolation, headless `./test-startup.sh` verification, and 3-layer local config isolation (`custom.el`, `init-preload-local.el`, `init-local.el`).
- **Dual-Mode Marisa Visuals**: Custom `marisa-theme.el` (Midnight Forest `#14151E`, White Apron `#F2EFE9`, Starlight Gold `#F4CF65`, and muted Mini-Hakkero prism accents) covering GUI and 24-bit TrueColor `emacs -nw`, with automatic PNG (GUI) / responsive 3-tier half-block `▀▄█` (terminal) dashboard banners.

## Repository Structure

- `early-init.el` — Pre-frame UI cleanup, `frame-inhibit-implied-resize`, and startup GC optimization
- `init.el` — Version guard, ELPA/use-package bootstrap, idle GC, and ordered module loading
- `test-startup.sh` — Headless batch startup verification (`./test-startup.sh` or `--offline`)
- `lisp/` — 14 cohesive modules (`init-base`, `init-minibuffer`, `init-windows`, `init-editing`, `init-treesitter`, `init-corfu`, `init-eglot`, `init-python`, `init-web`, `init-http`, `init-git`, `init-org`, `init-ai`, `init-dashboard`) plus `marisa-pixel-banner.el` and local `.example` templates
- `themes/marisa-theme.el` — Standalone Kirisame Marisa dark theme (including Tree-sitter, Vertico, Corfu, Magit, Org, Dashboard, Vterm, and ANSI colors)
- `banners/` — Custom Marisa ASCII banner, GUI PNG banner, and 24-bit half-block `.ans` preview
- `scripts/marisa_halfblock_gen.py` — Reusable Python converter turning any PNG into a responsive 3-tier 24-bit half-block Emacs banner

## Quick Start (Arch Linux / WSL2)

### 1. Install External Dependencies

```bash
# Core system tools & CJK font (required for GUI Emacs on WSLg)
sudo pacman -S --needed ripgrep fd git direnv cmake libvterm sqlite postgresql-libs noto-fonts-cjk
fc-cache -fv

# Python LSP & formatter (via uv)
uv tool install basedpyright
uv tool install ruff

# Frontend LSP & formatter (via pnpm)
pnpm add -g typescript typescript-language-server prettier
```

### 2. Clone & Configure Local Overrides

```bash
git clone https://github.com/xzco-o/marisa-emacs.d.git ~/.emacs.d
cd ~/.emacs.d

# Optional: enable proxy / custom ELPA mirrors / fonts (gitignored)
cp lisp/init-preload-local.el.example lisp/init-preload-local.el
cp lisp/init-local.el.example lisp/init-local.el
```

### 3. Verify Startup & Install Tree-sitter Grammars

```bash
./test-startup.sh
```

After opening Emacs, run `M-x my/treesit-install-all` once to compile the native Tree-sitter grammars (`python`, `typescript`, `tsx`, `javascript`, `json`, `css`, `bash`, `yaml`, `sql`).

### 4. Terminal TrueColor (`emacs -nw` + `tmux`)

Ensure `~/.zshrc` exports `COLORTERM=truecolor` and `~/.tmux.conf` includes:

```tmux
set -g default-terminal "tmux-256color"
set -ag terminal-overrides ",xterm-256color:RGB"
```

## Keybinding Quick Reference

| Category | Shortcut | Command / Workflow |
| :--- | :--- | :--- |
| Search & Buffers | `C-x b` / `M-s r` / `M-s f` | `consult-buffer` / `consult-ripgrep` / `consult-fd` |
| Refactoring | `M-s r` -> `C-.` `E` -> `r` -> `C-c C-c` | Project-wide search -> export -> `wgrep` batch edit |
| Jump & Windows | `C-;` / `M-o` / `C-x o` | `avy` jump (`.` for remote `embark`) / `ace-window` |
| Editing | `C-a` / `C-e` / `C-x u` / `M-i` | `mwim` / `vundo` tree / `symbol-overlay` highlight |
| Multi-Cursor | `C->` / `C-<` / `C-c C-<` | `multiple-cursors` mark next / previous / all |
| LSP & Diagnostics | `M-.` / `C-c e r` / `C-c e a` / `M-g f` | Go to definition / rename / code actions / Flymake list |
| Python & Harness | `C-c t t` / `C-c t h` | Run `uv run pytest -q` / `evals/run_eval.py` (jump errors: `M-g n`) |
| HTTP & API | `C-c C-r C-r` | Send FastAPI HTTP / SSE request inside Org `:verb:` block |
| Git & Terminal | `C-x g` / `C-c v` | `magit-status` (hunk-level review for Vibe Coding) / `vterm` |
| Org & AI | `C-c a` / `C-c c` / `C-c l` / `C-c g s` | Agenda / Capture (`w`/`b`/`s`) / Store source link / `gptel-send` |

## Customizing the Marisa Half-Block Banner

To regenerate the responsive terminal banner (`large: 60x17`, `medium: 46x13`, `compact: 32x9`) from your own PNG:

```bash
python3 scripts/marisa_halfblock_gen.py path/to/your-image.png \
  --widths 60,46,32 --bg "#14151E" \
  --out-el lisp/marisa-pixel-banner.el \
  --out-ans banners/marisa-halfblock.ans

# Preview directly in zsh/tmux
cat banners/marisa-halfblock.ans
```

## Troubleshooting

- **Startup errors**: Run `./test-startup.sh` or `emacs --debug-init` for a full backtrace.
- **Slow startup**: Run `M-x use-package-report` to inspect per-package load times.
- **Stale MELPA 404 errors**: Run `rm -rf ~/.emacs.d/elpa/archives && ./test-startup.sh`.
- **LSP / Virtualenv issues**: Check `M-x eglot-events-buffer` and `M-x envrc-reload` (ensure `direnv allow` was run in the project root).
- **Missing Tree-sitter highlighting**: Check `M-: (treesit-ready-p 'python)` and run `M-x my/treesit-install-all`.
