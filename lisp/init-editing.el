;;; init-editing.el --- 光标瞬移、可视化撤销、符号高亮与多光标 -*- lexical-binding: t; -*-

;; 1. Avy：全屏任意位置瞬移 + 与 Embark 联动的“隔空操作”
(use-package avy
  :bind (("C-;"   . avy-goto-char-timer)
         ("M-g g" . avy-goto-line))
  :config
  (setq avy-timeout-seconds 0.35
        avy-background t)
  (defun my/avy-action-embark (pt)
    "在目标位置 PT 隔空唤起 Embark 动作菜单，操作完成后光标留在原地。"
    (unwind-protect
        (save-excursion
          (goto-char pt)
          (embark-act))
      (select-window (cdr (ring-ref avy-ring 0))))
    t)
  ;; 触发 C-; 后输入目标前缀，先按 . 再按标签键即可隔空操作远端符号
  (setf (alist-get ?. avy-dispatch-alist) #'my/avy-action-embark))

;; 2. MWIM：智能行首/行尾（首次按跳代码内容首尾，再按跳物理行首尾）
(use-package mwim
  :bind (("C-a" . mwim-beginning-of-code-or-line)
         ("C-e" . mwim-end-of-code-or-line)))

;; 3. Vundo：图形化撤销树（替代存在丢历史风险的 undo-tree）
(use-package vundo
  :bind ("C-x u" . vundo)
  :config
  (setq vundo-glyph-alist vundo-unicode-symbols))

;; 4. Undo-fu-session：跨重启持久化撤销历史（自动受 no-littering 管理）
(use-package undo-fu-session
  :init
  (undo-fu-session-global-mode 1)
  :config
  (setq undo-fu-session-incompatible-files '("/COMMIT_EDITMSG\\'" "/git-rebase-todo\\'")))

;; 5. Symbol-overlay：同符号高亮、快速上下跳转与单文件批量改名
(use-package symbol-overlay
  :bind (("M-i" . symbol-overlay-put)
         ("M-n" . symbol-overlay-jump-next)
         ("M-p" . symbol-overlay-jump-prev)
         ("M-I" . symbol-overlay-remove-all)))

;; 6. Multiple-cursors：同屏几行内交互式多光标并发编辑
(use-package multiple-cursors
  :bind (("C->"     . mc/mark-next-like-this)
         ("C-<"     . mc/mark-previous-like-this)
         ("C-c C-<" . mc/mark-all-like-this)))

;; 7. Rainbow-delimiters：编程模式下按嵌套层级着色括号，读复杂字典/JSX 极清晰
(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))

(provide 'init-editing)
;;; init-editing.el ends here
