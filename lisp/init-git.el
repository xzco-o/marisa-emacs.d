;;; init-git.el --- Git 逐块审查（Magit）、双模 Diff-hl 与终端（Vterm） -*- lexical-binding: t; -*-

;; 1. Magit：Vibe Coding 后逐块（Hunk）审查、暂存与回滚的核心护栏
(use-package magit
  :bind ("C-x g" . magit-status)
  :config
  (setq magit-display-buffer-function #'magit-display-buffer-same-window-except-diff-v1
        magit-save-repository-buffers 'dontask))

;; 2. Diff-hl：双模兼容（GUI 用 Fringe 竖条，终端自动切 Margin，随客户端切换动态调整）
(use-package diff-hl
  :init
  (global-diff-hl-mode 1)
  :config
  (diff-hl-flydiff-mode 1)

  (defun my/sync-diff-hl-margin (&optional frame)
    "根据当前 Frame 类型自动开关 `diff-hl-margin-mode'。"
    (with-selected-frame (or frame (selected-frame))
      (if (display-graphic-p)
          (when diff-hl-margin-mode (diff-hl-margin-mode -1))
        (unless diff-hl-margin-mode (diff-hl-margin-mode 1)))))

  (if (daemonp)
      (add-hook 'server-after-make-frame-hook #'my/sync-diff-hl-margin)
    (my/sync-diff-hl-margin))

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
