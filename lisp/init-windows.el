;;; init-windows.el --- 多窗口快切、工作区标签与连续重复键 -*- lexical-binding: t; -*-

;; 1. Ace-window：按 M-o 在多窗格间一步直达（代码 / Magit / Vterm / Org）
(use-package ace-window
  :bind ("M-o" . ace-window)
  :config
  ;; 使用左手主行键位作为窗口标签，减少手指移动
  (setq aw-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l)
        aw-scope 'frame))

;; 2. 原生 tab-bar-mode：轻量多工作区标签（替代 ivy-view）
(use-package tab-bar
  :ensure nil
  :init
  (setq tab-bar-show 1                  ; 仅 2 个及以上标签页时显示（单标签自动隐藏）
        tab-bar-separator " "
        tab-bar-auto-width nil
        tab-bar-close-button-show nil
        tab-bar-new-button-show nil)
  (tab-bar-mode 1))

;; 3. 原生 winner-mode：按 C-c <left> / C-c <right> 撤销与重做窗口布局
(use-package winner
  :ensure nil
  :init
  (winner-mode 1))

;; 4. 原生 repeat-mode：替代大多数简单 hydra（如连按 C-x o o o 切窗、C-x ^ ^ 调高）
(use-package repeat
  :ensure nil
  :init
  (repeat-mode 1)
  :config
  (setq repeat-exit-timeout 3))

(provide 'init-windows)
;;; init-windows.el ends here
