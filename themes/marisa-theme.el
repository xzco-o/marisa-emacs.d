;;; marisa-theme.el --- Kirisame Marisa (雾雨魔理沙) 暗色星辰主题 -*- lexical-binding: t; -*-

;;; Commentary:
;; 角色视觉语言：魔法之森黑夜 + 黑魔女袍/白围裙 + 星光金发 + 克制版八卦炉星彩。
;; 完整适配 Emacs 29/30/31 原生 Tree-sitter、Eglot、Vertico、Corfu、Magit、Org 与 Dashboard。
;; 兼顾 GUI 与终端 24-bit TrueColor (`emacs -nw`)。

;;; Code:

(deftheme marisa
  "Kirisame Marisa — 黑白金主调、星彩点缀的护眼暗色主题。")

(let ((class '((class color) (min-colors 89)))
      ;; 1. 背景层级（Witch's Robe & Midnight Forest）
      (bg-main     "#14151E")
      (bg-alt      "#1B1D29")
      (bg-hl       "#222536")
      (bg-region   "#2D3148")
      (bg-border   "#32364C")
      ;; 2. 前景层级（White Apron & Frills）
      (fg-main     "#F2EFE9")
      (fg-dim      "#B8B5C4")
      (fg-muted    "#6E728A")
      ;; 3. 灵魂点缀色（Blonde Hair & Stardust Reverie）
      (gold        "#F4CF65")
      (gold-dim    "#C9A449")
      (gold-bg     "#332C1C")
      ;; 4. 语义辅助色（Mini-Hakkero & Master Spark Prism）
      (cyan        "#7AD3E8")
      (blue        "#8AA8F8")
      (magenta     "#E892C4")
      (violet      "#B99BF2")
      (green       "#8CD49B")
      (amber       "#F2A86B")
      (red         "#EC7A86")
      ;; 5. Diff 专用低饱和底色
      (diff-add-bg "#1B2D25")
      (diff-del-bg "#331D24")
      (diff-chg-bg "#2E261C"))

  (custom-theme-set-faces
   'marisa

   ;; ==================== 一、基础界面 ====================
   `(default ((,class (:background ,bg-main :foreground ,fg-main))))
   `(cursor ((,class (:background ,gold))))
   `(region ((,class (:background ,bg-region :extend t))))
   `(highlight ((,class (:background ,bg-hl))))
   `(hl-line ((,class (:background ,bg-hl :extend t))))
   `(fringe ((,class (:background ,bg-main :foreground ,fg-muted))))
   `(line-number ((,class (:background ,bg-main :foreground ,fg-muted))))
   `(line-number-current-line ((,class (:background ,bg-hl :foreground ,gold :weight bold))))
   `(vertical-border ((,class (:foreground ,bg-border))))
   `(window-divider ((,class (:foreground ,bg-border))))
   `(window-divider-first-pixel ((,class (:foreground ,bg-border))))
   `(window-divider-last-pixel ((,class (:foreground ,bg-border))))
   `(minibuffer-prompt ((,class (:foreground ,gold :weight bold))))
   `(link ((,class (:foreground ,cyan :underline t))))
   `(link-visited ((,class (:foreground ,violet :underline t))))
   `(shadow ((,class (:foreground ,fg-muted))))
   `(success ((,class (:foreground ,green :weight bold))))
   `(warning ((,class (:foreground ,amber :weight bold))))
   `(error ((,class (:foreground ,red :weight bold))))
   `(isearch ((,class (:background ,gold :foreground ,bg-main :weight bold))))
   `(lazy-highlight ((,class (:background ,gold-bg :foreground ,gold))))
   `(show-paren-match ((,class (:background ,gold-bg :foreground ,gold :weight bold :underline t))))
   `(show-paren-mismatch ((,class (:background ,red :foreground ,bg-main :weight bold))))

   ;; Mode-line 与 Tab-bar
   `(mode-line ((,class (:background ,bg-alt :foreground ,fg-main :box (:line-width 1 :color ,bg-border)))))
   `(mode-line-inactive ((,class (:background ,bg-main :foreground ,fg-muted :box (:line-width 1 :color ,bg-alt)))))
   `(mode-line-buffer-id ((,class (:foreground ,gold :weight bold))))
   `(mode-line-emphasis ((,class (:foreground ,cyan :weight bold))))
   `(mode-line-highlight ((,class (:background ,bg-hl :foreground ,gold))))
   `(tab-bar ((,class (:background ,bg-main :foreground ,fg-muted :box (:line-width (4 . 4) :color ,bg-main)))))
   `(tab-bar-tab ((,class (:background ,bg-alt :foreground ,gold :weight bold :underline (:color ,gold :position t) :box (:line-width (8 . 4) :color ,bg-alt)))))
   `(tab-bar-tab-inactive ((,class (:background ,bg-main :foreground ,fg-muted :box (:line-width (8 . 4) :color ,bg-main)))))

   ;; ==================== 二、语法高亮（含 Emacs 29/30/31 Tree-sitter 细分） ====================
   `(font-lock-builtin-face ((,class (:foreground ,cyan))))
   `(font-lock-comment-face ((,class (:foreground ,fg-muted :slant italic))))
   `(font-lock-comment-delimiter-face ((,class (:foreground ,fg-muted :slant italic))))
   `(font-lock-doc-face ((,class (:foreground ,fg-dim :slant italic))))
   `(font-lock-constant-face ((,class (:foreground ,magenta))))
   `(font-lock-function-name-face ((,class (:foreground ,blue :weight bold))))
   `(font-lock-function-call-face ((,class (:foreground ,blue))))
   `(font-lock-keyword-face ((,class (:foreground ,gold :weight bold))))
   `(font-lock-negation-char-face ((,class (:foreground ,red :weight bold))))
   `(font-lock-preprocessor-face ((,class (:foreground ,violet))))
   `(font-lock-regexp-grouping-backslash ((,class (:foreground ,gold-dim :weight bold))))
   `(font-lock-regexp-grouping-construct ((,class (:foreground ,magenta :weight bold))))
   `(font-lock-string-face ((,class (:foreground ,green))))
   `(font-lock-type-face ((,class (:foreground ,cyan :weight semi-bold))))
   `(font-lock-variable-name-face ((,class (:foreground ,fg-main))))
   `(font-lock-variable-use-face ((,class (:foreground ,fg-main))))
   `(font-lock-property-name-face ((,class (:foreground ,fg-dim))))
   `(font-lock-property-use-face ((,class (:foreground ,fg-dim))))
   `(font-lock-number-face ((,class (:foreground ,magenta))))
   `(font-lock-operator-face ((,class (:foreground ,gold-dim))))
   `(font-lock-bracket-face ((,class (:foreground ,fg-dim))))
   `(font-lock-delimiter-face ((,class (:foreground ,fg-muted))))
   `(font-lock-punctuation-face ((,class (:foreground ,fg-muted))))
   `(font-lock-misc-punctuation-face ((,class (:foreground ,gold-dim))))
   `(font-lock-escape-face ((,class (:foreground ,amber :weight bold))))
   `(font-lock-warning-face ((,class (:foreground ,amber :weight bold))))

   ;; ==================== 三、现代 Minibuffer 与补全生态 ====================
   ;; Vertico
   `(vertico-current ((,class (:background ,bg-hl :foreground ,gold :weight bold :extend t))))
   `(vertico-group-title ((,class (:foreground ,cyan :weight bold :slant italic))))
   `(vertico-group-separator ((,class (:foreground ,bg-border :strike-through t))))
   `(vertico-multiline ((,class (:foreground ,fg-muted))))

   ;; Orderless（4 级星彩分组高亮）
   `(orderless-match-face-0 ((,class (:foreground ,gold :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,cyan :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,magenta :weight bold))))
   `(orderless-match-face-3 ((,class (:foreground ,green :weight bold))))

   ;; Marginalia
   `(marginalia-documentation ((,class (:foreground ,fg-muted :slant italic))))
   `(marginalia-file-priv-dir ((,class (:foreground ,blue :weight bold))))
   `(marginalia-file-priv-exec ((,class (:foreground ,green))))
   `(marginalia-file-priv-read ((,class (:foreground ,gold-dim))))
   `(marginalia-file-priv-write ((,class (:foreground ,red))))
   `(marginalia-key ((,class (:foreground ,gold))))
   `(marginalia-type ((,class (:foreground ,cyan))))

   ;; Corfu
   `(corfu-default ((,class (:background ,bg-alt :foreground ,fg-main))))
   `(corfu-current ((,class (:background ,bg-hl :foreground ,gold :weight bold))))
   `(corfu-bar ((,class (:background ,gold-dim))))
   `(corfu-border ((,class (:background ,bg-border))))
   `(corfu-annotations ((,class (:foreground ,fg-muted :slant italic))))
   `(corfu-deprecated ((,class (:foreground ,fg-muted :strike-through t))))

   ;; ==================== 四、LSP / 诊断 / Git / 编辑增强 ====================
   ;; Flymake & Eglot
   `(flymake-error ((,class (:underline (:style wave :color ,red)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,amber)))))
   `(flymake-note ((,class (:underline (:style wave :color ,cyan)))))
   `(eglot-highlight-symbol-face ((,class (:background ,gold-bg :weight bold))))
   `(eglot-inlay-hint-face ((,class (:foreground ,fg-muted :height 0.9 :slant italic))))
   `(eglot-diagnostic-tag-unnecessary-face ((,class (:foreground ,fg-muted :underline (:style wave :color ,fg-muted)))))

   ;; Magit（含 Diff 红绿块与区块头）
   `(magit-section-heading ((,class (:foreground ,gold :weight bold))))
   `(magit-section-highlight ((,class (:background ,bg-hl :extend t))))
   `(magit-branch-local ((,class (:foreground ,cyan :weight bold))))
   `(magit-branch-remote ((,class (:foreground ,green :weight bold))))
   `(magit-branch-current ((,class (:foreground ,gold :weight bold :box (:line-width 1 :color ,gold-dim)))))
   `(magit-tag ((,class (:foreground ,amber :weight bold))))
   `(magit-hash ((,class (:foreground ,fg-muted))))
   `(magit-diff-file-heading ((,class (:foreground ,fg-main :weight bold))))
   `(magit-diff-file-heading-highlight ((,class (:background ,bg-hl :foreground ,gold :weight bold :extend t))))
   `(magit-diff-hunk-heading ((,class (:background ,bg-alt :foreground ,fg-dim :extend t))))
   `(magit-diff-hunk-heading-highlight ((,class (:background ,bg-region :foreground ,gold :weight bold :extend t))))
   `(magit-diff-added ((,class (:background ,diff-add-bg :foreground ,green :extend t))))
   `(magit-diff-added-highlight ((,class (:background ,diff-add-bg :foreground ,green :weight bold :extend t))))
   `(magit-diff-removed ((,class (:background ,diff-del-bg :foreground ,red :extend t))))
   `(magit-diff-removed-highlight ((,class (:background ,diff-del-bg :foreground ,red :weight bold :extend t))))
   `(magit-diff-context ((,class (:foreground ,fg-muted))))
   `(magit-diff-context-highlight ((,class (:background ,bg-alt :foreground ,fg-dim :extend t))))
   `(magit-diffstat-added ((,class (:foreground ,green))))
   `(magit-diffstat-removed ((,class (:foreground ,red))))

   ;; Diff-hl
   `(diff-hl-insert ((,class (:background ,diff-add-bg :foreground ,green))))
   `(diff-hl-delete ((,class (:background ,diff-del-bg :foreground ,red))))
   `(diff-hl-change ((,class (:background ,diff-chg-bg :foreground ,amber))))

   ;; Rainbow-delimiters（7 级 Master Spark 八卦炉光谱）
   `(rainbow-delimiters-depth-1-face ((,class (:foreground ,gold))))
   `(rainbow-delimiters-depth-2-face ((,class (:foreground ,cyan))))
   `(rainbow-delimiters-depth-3-face ((,class (:foreground ,magenta))))
   `(rainbow-delimiters-depth-4-face ((,class (:foreground ,green))))
   `(rainbow-delimiters-depth-5-face ((,class (:foreground ,amber))))
   `(rainbow-delimiters-depth-6-face ((,class (:foreground ,violet))))
   `(rainbow-delimiters-depth-7-face ((,class (:foreground ,blue))))
   `(rainbow-delimiters-unmatched-face ((,class (:background ,red :foreground ,bg-main :weight bold))))

   ;; Symbol-overlay
   `(symbol-overlay-default-face ((,class (:background ,gold-bg :foreground ,gold :weight bold))))
   `(symbol-overlay-face-1 ((,class (:background ,bg-region :foreground ,cyan :weight bold))))
   `(symbol-overlay-face-2 ((,class (:background ,bg-region :foreground ,magenta :weight bold))))
   `(symbol-overlay-face-3 ((,class (:background ,bg-region :foreground ,green :weight bold))))
   `(symbol-overlay-face-4 ((,class (:background ,bg-region :foreground ,amber :weight bold))))

   ;; Vundo（可视化撤销树）
   `(vundo-default ((,class (:foreground ,fg-muted))))
   `(vundo-node ((,class (:foreground ,fg-dim))))
   `(vundo-stem ((,class (:foreground ,bg-border))))
   `(vundo-branch-stem ((,class (:foreground ,gold-dim :weight bold))))
   `(vundo-saved ((,class (:foreground ,green :weight bold))))
   `(vundo-last-saved ((,class (:foreground ,cyan :weight bold))))
   `(vundo-highlight ((,class (:foreground ,gold :weight bold))))

   ;; ==================== 五、Org-mode（魔法书星辰层级） ====================
   `(org-document-title ((,class (:foreground ,gold :weight bold :height 1.3))))
   `(org-document-info ((,class (:foreground ,cyan))))
   `(org-document-info-keyword ((,class (:foreground ,fg-muted))))
   `(org-level-1 ((,class (:foreground ,gold :weight bold :height 1.15))))
   `(org-level-2 ((,class (:foreground ,cyan :weight bold :height 1.08))))
   `(org-level-3 ((,class (:foreground ,blue :weight bold))))
   `(org-level-4 ((,class (:foreground ,magenta :weight semi-bold))))
   `(org-level-5 ((,class (:foreground ,green))))
   `(org-level-6 ((,class (:foreground ,amber))))
   `(org-todo ((,class (:background ,diff-del-bg :foreground ,red :weight bold))))
   `(org-done ((,class (:background ,diff-add-bg :foreground ,green :weight bold))))
   `(org-headline-done ((,class (:foreground ,fg-muted :strike-through t))))
   `(org-tag ((,class (:foreground ,violet :weight normal))))
   `(org-date ((,class (:foreground ,cyan :underline t))))
   `(org-code ((,class (:background ,bg-alt :foreground ,amber))))
   `(org-verbatim ((,class (:background ,bg-alt :foreground ,green))))
   `(org-block ((,class (:background ,bg-alt :foreground ,fg-main :extend t))))
   `(org-block-begin-line ((,class (:background ,bg-hl :foreground ,gold-dim :slant italic :extend t))))
   `(org-block-end-line ((,class (:background ,bg-hl :foreground ,gold-dim :slant italic :extend t))))
   `(org-table ((,class (:foreground ,fg-dim))))
   `(org-checkbox ((,class (:foreground ,gold :weight bold))))
   `(org-agenda-structure ((,class (:foreground ,gold :weight bold))))
   `(org-agenda-date-today ((,class (:foreground ,cyan :weight bold :underline t))))

   ;; ==================== 六、Dashboard 专属 Face ====================
   `(dashboard-banner-logo-title ((,class (:foreground ,gold :weight bold :height 1.1))))
   `(dashboard-text-banner ((,class (:foreground ,gold-dim :weight bold))))
   `(dashboard-heading ((,class (:foreground ,gold :weight bold))))
   `(dashboard-items-face ((,class (:foreground ,fg-main))))
   `(dashboard-no-items-face ((,class (:foreground ,fg-muted :slant italic))))
   `(dashboard-navigator ((,class (:foreground ,cyan :weight bold))))
   `(dashboard-footer ((,class (:foreground ,fg-dim :slant italic))))
   `(dashboard-footer-icon ((,class (:foreground ,gold))))
   ;; ==================== 七、导航、弹窗菜单与 Dired ====================
   ;; Avy（C-; 瞬移字母改用星光金/冰蓝高对比度徽章）
   `(avy-lead-face ((,class (:background ,gold :foreground ,bg-main :weight bold))))
   `(avy-lead-face-0 ((,class (:background ,cyan :foreground ,bg-main :weight bold))))
   `(avy-lead-face-1 ((,class (:background ,magenta :foreground ,bg-main :weight bold))))
   `(avy-lead-face-2 ((,class (:background ,green :foreground ,bg-main :weight bold))))
   `(avy-background-face ((,class (:foreground ,fg-muted))))

   ;; Ace-window（M-o 窗口标签）
   `(aw-leading-char-face ((,class (:foreground ,gold :weight bold :height 1.8))))
   `(aw-background-face ((,class (:foreground ,fg-muted))))

   ;; Which-key（内置快捷键提示）
   `(which-key-key-face ((,class (:foreground ,gold :weight bold))))
   `(which-key-separator-face ((,class (:foreground ,fg-muted))))
   `(which-key-group-description-face ((,class (:foreground ,cyan :weight bold))))
   `(which-key-command-description-face ((,class (:foreground ,fg-main))))

   ;; Transient（Magit 与 gptel-menu 底部面板）
   `(transient-heading ((,class (:foreground ,gold :weight bold))))
   `(transient-key ((,class (:foreground ,cyan :weight bold))))
   `(transient-key-stay ((,class (:foreground ,green :weight bold))))
   `(transient-key-exit ((,class (:foreground ,magenta :weight bold))))
   `(transient-value ((,class (:foreground ,amber :weight bold))))
   `(transient-inactive-value ((,class (:foreground ,fg-muted))))

   ;; 原生 Dired
   `(dired-directory ((,class (:foreground ,blue :weight bold))))
   `(dired-symlink ((,class (:foreground ,cyan :slant italic))))
   `(dired-marked ((,class (:background ,gold-bg :foreground ,gold :weight bold))))
   `(dired-flagged ((,class (:background ,diff-del-bg :foreground ,red :weight bold))))
   `(dired-header ((,class (:foreground ,gold :weight bold))))
   `(dired-ignored ((,class (:foreground ,fg-muted))))

   ;; ==================== 八、检索重构、编译、多光标与 Verb ====================
   ;; Consult / Embark / wgrep / Xref
   `(consult-file ((,class (:foreground ,fg-main))))
   `(consult-line-number ((,class (:foreground ,gold-dim))))
   `(consult-preview-line ((,class (:background ,bg-hl :extend t))))
   `(consult-highlight-match ((,class (:background ,gold-bg :foreground ,gold :weight bold))))
   `(embark-keybinding ((,class (:foreground ,gold :weight bold))))
   `(wgrep-face ((,class (:background ,diff-chg-bg :foreground ,amber :weight bold))))
   `(wgrep-done-face ((,class (:foreground ,green :weight bold))))
   `(wgrep-file-face ((,class (:background ,bg-alt :foreground ,cyan))))
   `(wgrep-reject-face ((,class (:foreground ,red :weight bold))))
   `(xref-file-header ((,class (:foreground ,gold :weight bold))))
   `(xref-line-number ((,class (:foreground ,fg-muted))))
   `(xref-match ((,class (:background ,gold-bg :foreground ,gold :weight bold))))

   ;; Compilation（pytest / Harness 输出）
   `(compilation-info ((,class (:foreground ,green :weight bold))))
   `(compilation-warning ((,class (:foreground ,amber :weight bold))))
   `(compilation-error ((,class (:foreground ,red :weight bold))))
   `(compilation-line-number ((,class (:foreground ,gold))))
   `(compilation-column-number ((,class (:foreground ,fg-muted))))

   ;; Multiple-cursors（副光标与选区）
   `(mc/cursor-face ((,class (:background ,cyan :foreground ,bg-main))))
   `(mc/region-face ((,class (:background ,bg-region))))

   ;; Verb（Org 内 HTTP/SSE 联调高亮）
   `(verb-http-keyword ((,class (:foreground ,gold :weight bold))))
   `(verb-header ((,class (:foreground ,cyan))))
   `(verb-code-tag ((,class (:foreground ,magenta))))

   ;; ==================== 九、Vterm 与 ANSI 终端 8 色统一 ====================
   `(vterm-color-black ((,class (:foreground ,bg-border :background ,bg-border))))
   `(vterm-color-red ((,class (:foreground ,red :background ,red))))
   `(vterm-color-green ((,class (:foreground ,green :background ,green))))
   `(vterm-color-yellow ((,class (:foreground ,gold :background ,gold))))
   `(vterm-color-blue ((,class (:foreground ,blue :background ,blue))))
   `(vterm-color-magenta ((,class (:foreground ,magenta :background ,magenta))))
   `(vterm-color-cyan ((,class (:foreground ,cyan :background ,cyan))))
   `(vterm-color-white ((,class (:foreground ,fg-main :background ,fg-main))))
   `(ansi-color-black ((,class (:foreground ,bg-border :background ,bg-border))))
   `(ansi-color-red ((,class (:foreground ,red :background ,red))))
   `(ansi-color-green ((,class (:foreground ,green :background ,green))))
   `(ansi-color-yellow ((,class (:foreground ,gold :background ,gold))))
   `(ansi-color-blue ((,class (:foreground ,blue :background ,blue))))
   `(ansi-color-magenta ((,class (:foreground ,magenta :background ,magenta))))
   `(ansi-color-cyan ((,class (:foreground ,cyan :background ,cyan))))
   `(ansi-color-white ((,class (:foreground ,fg-main :background ,fg-main))))))



;;;###autoload
(when (and (boundp 'custom-theme-load-path) load-file-name)
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'marisa)
;;; marisa-theme.el ends here
