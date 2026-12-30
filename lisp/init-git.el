;;; init-git.el --- Git 逐块审查（Magit）、实时变更条（Diff-hl）与终端（Vterm） -*- lexical-binding: t; -*-

;; 1. Magit：Vibe Coding 后逐块（Hunk）审查、暂存与回滚的核心护栏
(use-package magit
  :bind ("C-x g" . magit-status)
  :config
  (setq magit-display-buffer-function #'magit-display-buffer-same-window-except-diff-v1
        magit-save-repository-buffers 'dontask))

;; 2. Diff-hl：在行号侧边实时标注 Git 增删改，并与 Magit 刷新联动
(use-package diff-hl
  :init
  (global-diff-hl-mode 1)
  :config
  (diff-hl-flydiff-mode 1)
  (unless (display-graphic-p)
    (diff-hl-margin-mode 1))
  (add-hook 'magit-pre-refresh-hook #'diff-hl-magit-pre-refresh)
  (add-hook 'magit-post-refresh-hook #'diff-hl-magit-post-refresh))

;; 3. Vterm：唯一内置终端方案（Arch 下需 pacman -S cmake libvterm）
(use-package vterm
  :if (and module-file-suffix (executable-find "cmake"))
  :bind ("C-c v" . vterm)
  :config
  (setq vterm-max-scrollback 10000
        vterm-kill-buffer-on-exit t))

(provide 'init-git)
;;; init-git.el ends here
