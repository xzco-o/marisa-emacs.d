;;; init-minibuffer.el --- 现代 Minibuffer 补全、检索与跨文件批量重构 -*- lexical-binding: t; -*-

;; 1. Vertico：极简垂直 Minibuffer 补全界面
(use-package vertico
  :init
  (vertico-mode 1)
  :config
  (setq vertico-cycle t
        vertico-count 14))

;; 2. Orderless：空格分词乱序匹配（替代传统前缀/模糊匹配）
(use-package orderless
  :init
  (setq completion-styles '(orderless basic)
        completion-category-defaults nil
        completion-category-overrides '((file (styles partial-completion)))))

;; 3. Marginalia：在候选列表右侧补充文档摘要、文件权限与变量值
(use-package marginalia
  :init
  (marginalia-mode 1))

;; 4. Consult：现代检索全家桶（替代 counsel/swiper）
(use-package consult
  :bind (("C-x b"   . consult-buffer)      ; 统一切换 Buffer / recentf / 书签
         ("C-x p b" . consult-project-buffer)
         ("M-y"     . consult-yank-pop)    ; 可视化剪贴板历史
         ("M-g i"   . consult-imenu)       ; 当前文件函数/类大纲跳转
         ("M-g f"   . consult-flymake)     ; 列出当前文件诊断报错
         ("M-s l"   . consult-line)        ; 当前文件行搜索
         ("M-s r"   . consult-ripgrep)     ; 全项目高速 ripgrep 搜索
         ("M-s f"   . consult-fd))         ; 全项目高速 fd 找文件
  :config
  ;; 仅在安装了 ripgrep 时确保 consult-ripgrep 使用 --hidden 且忽略 .git
  (setq consult-ripgrep-args
        "rg --null --line-buffered --color=never --max-columns=1000 --path-separator / --smart-case --no-heading --with-filename --line-number --search-zip"))

;; 5. Embark：上下文动作菜单（C-. 触发，配合 E 导出搜索结果）
(use-package embark
  :bind (("C-."   . embark-act)
         ("C-c ." . embark-dwim)
         ("C-h B" . embark-bindings))
  :init
  (setq prefix-help-command #'embark-prefix-help-command))

;; 6. Embark + Consult 联动（支持从 consult-ripgrep 一键导出到 grep-mode）
(use-package embark-consult
  :after (embark consult)
  :hook (embark-collect-mode . consult-preview-at-point-mode))

;; 7. wgrep：在导出的 grep-mode 中按 C-c C-p 直接跨文件批量编辑并写回
(use-package wgrep
  :after grep
  :config
  (setq wgrep-auto-save-buffer t
        wgrep-enable-key "r"))

(provide 'init-minibuffer)
;;; init-minibuffer.el ends here
