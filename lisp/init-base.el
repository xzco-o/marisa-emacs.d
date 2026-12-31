;;; init-base.el --- 基础体验、目录卫生与 Emacs 30/31 原生能力 -*- lexical-binding: t; -*-

;; 1. 统一 UTF-8 编码与缩进规范
(set-language-environment "UTF-8")
(prefer-coding-system 'utf-8)
(setq-default indent-tabs-mode nil
              tab-width 4)

;; 2. 使用 no-littering 将所有插件运行状态收归 ~/.config/emacs/var/，不污染配置根目录
(use-package no-littering
  :demand t
  :config
  ;; 同步收归自动保存文件目录
  (when (fboundp 'no-littering-theme-backups)
    (no-littering-theme-backups)))

;; 3. 彻底杜绝 .#file、file~、#file# 污染 Git 项目目录
(setq create-lockfiles nil
      make-backup-files nil
      auto-save-default nil
      ring-bell-function 'ignore
      use-short-answers t) ; y/n 替代 yes/no

;; 4. Emacs 29/30/31 原生增强全家桶（零外部插件）
(when (fboundp 'pixel-scroll-precision-mode)
  (pixel-scroll-precision-mode 1)) ; 替代 good-scroll
(when (fboundp 'which-key-mode)
  (which-key-mode 1))              ; Emacs 30+ 内置快捷键提示
(when (fboundp 'editorconfig-mode)
  (editorconfig-mode 1))           ; Emacs 30+ 内置 EditorConfig 支持

(savehist-mode 1)                  ; 替代 amx，持久化 Minibuffer 历史与排序
(save-place-mode 1)                ; 记住上次打开文件的光标位置
(recentf-mode 1)                   ; 最近打开文件历史
(delete-selection-mode 1)          ; 选中文本后输入直接覆盖
(electric-pair-mode 1)             ; 括号与引号自动配对
(global-auto-revert-mode 1)        ; 外部工具（Codex/Git）修改文件后自动刷新 Buffer
(column-number-mode 1)             ; 状态栏显示列号
(global-hl-line-mode 1)            ; 高亮当前行

;; 5. 原生 Dired 轻度增强（替代重型 treemacs）
(use-package dired
  :ensure nil
  :config
  (setq dired-dwim-target t                      ; 双窗格 Dired 复制/移动自动瞄准另一侧
        dired-kill-when-opening-new-dired-buffer t
        dired-recursive-copies 'always
        dired-recursive-deletes 'top
        dired-listing-switches "-alh --group-directories-first"))

;; 6. 原生 project.el 增强（替代 projectile）
(use-package project
  :ensure nil
  :config
  ;; 识别非 Git 目录或子项目根标志
  (setq project-vc-extra-root-markers '(".envrc" "pyproject.toml" "package.json")))

;; 原生行号显示（仅在编程与配置模式下开启，避免污染 Dashboard/Vterm/Magit）
(use-package display-line-numbers
  :ensure nil
  ;; :hook ((prog-mode conf-mode yaml-ts-mode) . display-line-numbers-mode)
  :hook ((prog-mode conf-mode yaml-ts-mode text-mode) . display-line-numbers-mode)
  :config
  (setq display-line-numbers-type t          ; 绝对行号（如需相对行号改为 'relative）
        display-line-numbers-width-start t)) ; 按文件总行数预留宽度，滚动不抖动

(provide 'init-base)
;;; init-base.el ends here
