#!/usr/bin/env python3
"""Generate a responsive (multi-breakpoint) 24-bit TrueColor half-block (▀▄█)
Marisa banner for Emacs (`emacs -nw` & GUI) plus a terminal .ans preview.

Usage:
  python3 marisa_halfblock_gen.py input.png \
    --widths 60,46,32 --bg "#14151E" \
    --out-el lisp/marisa-pixel-banner.el \
    --out-ans banners/marisa-halfblock.ans
"""

import argparse
from collections import deque
from pathlib import Path
from PIL import Image, ImageEnhance


def hex_to_rgb(h: str) -> tuple[int, int, int]:
    h = h.lstrip("#")
    return tuple(int(h[i : i + 2], 16) for i in (0, 2, 4))


def rgb_to_hex(rgb: tuple[int, int, int]) -> str:
    return f"#{rgb[0]:02X}{rgb[1]:02X}{rgb[2]:02X}"


def flood_fill_remove_white_bg(img: Image.Image, threshold: int = 242) -> Image.Image:
    """Remove connected near-white outer background while keeping internal white highlights."""
    rgba = img.convert("RGBA")
    w, h = rgba.size
    px = rgba.load()

    border_transparent = sum(
        1 for x in range(w) if px[x, 0][3] < 128 or px[x, h - 1][3] < 128
    )
    if border_transparent > w * 0.5:
        return rgba

    visited = [[False] * w for _ in range(h)]
    q = deque()

    def is_bg(r: int, g: int, b: int, a: int) -> bool:
        return a < 128 or (r >= threshold and g >= threshold and b >= threshold)

    for x in range(w):
        for y in (0, h - 1):
            if is_bg(*px[x, y]) and not visited[y][x]:
                visited[y][x] = True
                q.append((x, y))
    for y in range(h):
        for x in (0, w - 1):
            if is_bg(*px[x, y]) and not visited[y][x]:
                visited[y][x] = True
                q.append((x, y))

    while q:
        cx, cy = q.popleft()
        px[cx, cy] = (0, 0, 0, 0)
        for nx, ny in ((cx + 1, cy), (cx - 1, cy), (cx, cy + 1), (cx, cy - 1)):
            if 0 <= nx < w and 0 <= ny < h and not visited[ny][nx]:
                if is_bg(*px[nx, ny]):
                    visited[ny][nx] = True
                    q.append((nx, ny))

    return rgba


def build_halfblock_rows(
    rgba_cropped: Image.Image,
    target_cols: int,
    bg_hex: str,
    pixel_art: bool = False,
) -> tuple[list[list[tuple[str, str | None, str | None]]], int, int]:
    """Return RLE-compressed rows of (text, fg_hex, bg_hex), plus (cols, term_rows)."""
    orig_w, orig_h = rgba_cropped.size
    target_px_h = max(2, int(round(orig_h * (target_cols / orig_w))))
    if target_px_h % 2 == 1:
        target_px_h += 1

    resample = Image.Resampling.NEAREST if pixel_art else Image.Resampling.LANCZOS
    resized = rgba_cropped.resize((target_cols, target_px_h), resample)
    px = resized.load()
    bg_rgb = hex_to_rgb(bg_hex)

    def blend(r: int, g: int, b: int, a: int) -> tuple[int, int, int] | None:
        if a < 80:
            return None
        alpha = a / 255.0
        return (
            int(round(r * alpha + bg_rgb[0] * (1 - alpha))),
            int(round(g * alpha + bg_rgb[1] * (1 - alpha))),
            int(round(b * alpha + bg_rgb[2] * (1 - alpha))),
        )

    rows: list[list[tuple[str, str | None, str | None]]] = []
    for y in range(0, target_px_h, 2):
        cell_runs: list[tuple[str, str | None, str | None]] = []
        for x in range(target_cols):
            top = blend(*px[x, y])
            bot = blend(*px[x, y + 1])

            if top is None and bot is None:
                ch, fg, bg = " ", None, None
            elif top is not None and bot is None:
                ch, fg, bg = "▀", rgb_to_hex(top), None
            elif top is None and bot is not None:
                ch, fg, bg = "▄", rgb_to_hex(bot), None
            elif top == bot:
                ch, fg, bg = "█", rgb_to_hex(top), None
            else:
                ch, fg, bg = "▀", rgb_to_hex(top), rgb_to_hex(bot)

            if cell_runs and cell_runs[-1][1] == fg and cell_runs[-1][2] == bg:
                prev_ch, prev_fg, prev_bg = cell_runs[-1]
                cell_runs[-1] = (prev_ch + ch, prev_fg, prev_bg)
            else:
                cell_runs.append((ch, fg, bg))

        while cell_runs and cell_runs[-1][1] is None and cell_runs[-1][2] is None:
            text = cell_runs[-1][0].rstrip(" ")
            if text:
                cell_runs[-1] = (text, None, None)
                break
            cell_runs.pop()

        rows.append(cell_runs)

    return rows, target_cols, target_px_h // 2


def write_ans(rows: list[list[tuple[str, str | None, str | None]]], out_path: Path) -> None:
    lines: list[str] = []
    for row in rows:
        parts: list[str] = []
        for text, fg, bg in row:
            codes: list[str] = []
            if fg:
                r, g, b = hex_to_rgb(fg)
                codes.append(f"38;2;{r};{g};{b}")
            if bg:
                r, g, b = hex_to_rgb(bg)
                codes.append(f"48;2;{r};{g};{b}")
            if codes:
                parts.append(f"\x1b[{';'.join(codes)}m{text}\x1b[0m")
            else:
                parts.append(text)
        lines.append("".join(parts))
    out_path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def write_responsive_elisp(
    tiers: list[tuple[str, int, int, list[list[tuple[str, str | None, str | None]]]]],
    out_path: Path,
) -> None:
    """Emit responsive multi-tier Elisp banner with automatic window-resize support."""
    summary = ", ".join(f"{name}:{c}x{r}" for name, c, r, _ in tiers)
    el_lines = [
        ";;; marisa-pixel-banner.el --- 自适应尺寸的雾雨魔理沙 24-bit 半块字符 Banner -*- lexical-binding: t; -*-",
        "",
        f";; 内置多档响应尺寸：{summary}（由 marisa_halfblock_gen.py 自动生成）",
        ";; 特性：根据当前窗口宽高（含 tmux 分屏缩放）自动挑选最合适档位并实时居中，",
        ";;       窗口过小时自动降级为单行标题，保证下方文件/项目列表永不被挤出首屏。",
        "",
        "(defconst my/marisa-halfblock-tiers",
        "  '(",
    ]
    for name, cols, term_rows, rows in tiers:
        el_lines.append(f"    ({name} {cols} {term_rows}")
        el_lines.append("     (")
        for row in rows:
            items = []
            for text, fg, bg in row:
                esc_text = text.replace("\\", "\\\\").replace('"', '\\"')
                fg_s = f'"{fg}"' if fg else "nil"
                bg_s = f'"{bg}"' if bg else "nil"
                items.append(f'("{esc_text}" {fg_s} {bg_s})')
            el_lines.append("      (" + " ".join(items) + ")")
        el_lines.append("      ))")

    el_lines.extend([
        "    )",
        "  \"按从大到小排列的响应档位列表：(NAME COLS ROWS RLE-ROWS)。\")",
        "",
        "(defvar-local my/marisa--banner-bounds nil",
        "  \"记录当前 *dashboard* 中半块 Banner 的 (START . END) 标记区间，用于窗口缩放时原地重绘。\")",
        "",
        "(defvar-local my/marisa--last-window-size nil",
        "  \"记录上次渲染时的 (WIN-WIDTH . WIN-HEIGHT)，避免无效重绘。\")",
        "",
        "(defun my/marisa--pick-tier (win-w win-h)",
        "  \"根据当前窗口宽 WIN-W 与高 WIN-H 自动选择最合适的半块字符档位。\"",
        "  ;; 为下方标题、Navigator 与 Recents/Projects 至少预留 16 行，两侧各留至少 4 列呼吸感",
        "  (let ((max-cols (- win-w 8))",
        "        (max-rows (- win-h 16)))",
        "    (seq-find (lambda (tier)",
        "                (and (<= (nth 1 tier) max-cols)",
        "                     (<= (nth 2 tier) max-rows)))",
        "              my/marisa-halfblock-tiers)))",
        "",
        "(defun my/marisa-insert-halfblock-banner (&optional win)",
        "  \"在当前光标处按窗口 WIN 尺寸自适应插入居中魔理沙半块 Banner，返回 (START . END)。\"",
        "  (let* ((w (or win (get-buffer-window (current-buffer)) (selected-window)))",
        "         (win-w (window-body-width w))",
        "         (win-h (window-body-height w))",
        "         (tier (my/marisa--pick-tier win-w win-h))",
        "         (start (point-marker)))",
        "    (setq my/marisa--last-window-size (cons win-w win-h))",
        "    (if tier",
        "        (let* ((banner-w (nth 1 tier))",
        "               (rows (nth 3 tier))",
        "               (pad (make-string (max 0 (/ (- win-w banner-w) 2)) ?\\s)))",
        "          (dolist (row rows)",
        "            (insert pad)",
        "            (dolist (seg row)",
        "              (let* ((txt (nth 0 seg))",
        "                     (fg  (nth 1 seg))",
        "                     (bg  (nth 2 seg))",
        "                     (face (append (when fg (list :foreground fg))",
        "                                   (when bg (list :background bg)))))",
        "                (if face",
        "                    (insert (propertize txt 'face face))",
        "                  (insert txt))))",
        "            (insert \"\\n\")))",
        "      ;; 极小分屏优雅降级：单行星光标题，确保首屏可用",
        "      (let* ((title \"* K I R I S A M E   M A R I S A *\")",
        "             (pad (make-string (max 0 (/ (- win-w (length title)) 2)) ?\\s)))",
        "        (insert pad (propertize title 'face '(:foreground \"#F4CF65\" :weight bold)) \"\\n\")))",
        "    (let ((end (point-marker)))",
        "      (set-marker-insertion-type end t)",
        "      (cons start end))))",
        "",
        "(defun my/dashboard-replace-with-halfblock-banner ()",
        "  \"将 *dashboard* 中的占位 Banner 替换为自适应 24-bit 魔理沙半块字符画。\"",
        "  (when (get-buffer dashboard-buffer-name)",
        "    (with-current-buffer dashboard-buffer-name",
        "      (let ((inhibit-read-only t))",
        "        (save-excursion",
        "          (goto-char (point-min))",
        "          (when (re-search-forward \"MARISA_HALFBLOCK_PLACEHOLDER\" nil t)",
        "            (delete-region (line-beginning-position)",
        "                           (min (point-max) (1+ (line-end-position))))",
        "            (setq my/marisa--banner-bounds",
        "                  (my/marisa-insert-halfblock-banner))))))))",
        "",
        "(defun my/dashboard-resize-halfblock-banner (&optional frame)",
        "  \"终端或 tmux 分屏缩放时，自动重选合适档位并原地重绘 *dashboard* 顶部 Banner。\"",
        "  (when-let* ((buf (get-buffer dashboard-buffer-name))",
        "              (win (get-buffer-window buf frame)))",
        "    (with-current-buffer buf",
        "      (let ((cur-size (cons (window-body-width win) (window-body-height win))))",
        "        (when (and my/marisa--banner-bounds",
        "                   (not (equal cur-size my/marisa--last-window-size)))",
        "          (let ((inhibit-read-only t)",
        "                (start (car my/marisa--banner-bounds))",
        "                (end   (cdr my/marisa--banner-bounds)))",
        "            (when (and (marker-position start) (marker-position end))",
        "              (save-excursion",
        "                (delete-region start end)",
        "                (goto-char start)",
        "                (setq my/marisa--banner-bounds",
        "                      (my/marisa-insert-halfblock-banner win))))))))))",
        "",
        "(add-hook 'window-size-change-functions #'my/dashboard-resize-halfblock-banner)",
        "",
        "(provide 'marisa-pixel-banner)",
        ";;; marisa-pixel-banner.el ends here",
        "",
    ])
    out_path.write_text("\n".join(el_lines), encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser(description="Generate responsive 24-bit half-block Emacs banner.")
    parser.add_argument("input", type=Path, help="Input PNG image path")
    parser.add_argument("--widths", default="60,46,32", help="Comma-separated breakpoint widths (large,medium,compact)")
    parser.add_argument("--bg", default="#14151E", help="Theme background hex color (default: #14151E)")
    parser.add_argument("--saturation", type=float, default=1.18, help="RGB saturation boost (default: 1.18)")
    parser.add_argument("--pixel-art", action="store_true", help="Use nearest-neighbor resampling")
    parser.add_argument("--out-el", type=Path, required=True, help="Output Emacs Lisp banner file")
    parser.add_argument("--out-ans", type=Path, required=True, help="Output ANSI preview file (medium tier)")
    args = parser.parse_args()

    img = Image.open(args.input).convert("RGBA")
    if args.saturation != 1.0:
        r, g, b, a = img.split()
        rgb = ImageEnhance.Color(Image.merge("RGB", (r, g, b))).enhance(args.saturation)
        r2, g2, b2 = rgb.split()
        img = Image.merge("RGBA", (r2, g2, b2, a))

    rgba = flood_fill_remove_white_bg(img)
    bbox = rgba.getbbox()
    if bbox:
        rgba = rgba.crop(bbox)

    widths = sorted([int(w.strip()) for w in args.widths.split(",") if w.strip()], reverse=True)
    tier_names = ["large", "medium", "compact", "tiny"]
    tiers = []
    for idx, w in enumerate(widths):
        name = tier_names[idx] if idx < len(tier_names) else f"tier-{w}"
        rows, cols, term_rows = build_halfblock_rows(rgba, w, args.bg, args.pixel_art)
        tiers.append((name, cols, term_rows, rows))

    args.out_el.parent.mkdir(parents=True, exist_ok=True)
    args.out_ans.parent.mkdir(parents=True, exist_ok=True)
    write_responsive_elisp(tiers, args.out_el)
    # Write the largest or middle tier to .ans for quick terminal preview
    preview_tier = tiers[min(1, len(tiers) - 1)]
    write_ans(preview_tier[3], args.out_ans)
    print("OK:", ", ".join(f"{n}={c}x{r}" for n, c, r, _ in tiers))


if __name__ == "__main__":
    main()
