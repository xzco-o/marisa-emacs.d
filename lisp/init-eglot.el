;;; init-eglot.el --- 通用 IDE 底座（Eglot + Flymake + Apheleia + Envrc） -*- lexical-binding: t; -*-

;; 1. Eglot：Emacs 内置 LSP 客户端（仅在打开代码文件时按需拉起）
(use-package eglot
  :ensure nil
  :bind (:map eglot-mode-map
              ("C-c e r" . eglot-rename)       ; 语义级跨文件重命名
              ("C-c e a" . eglot-code-actions) ; 快速修复/自动导包
              ("C-c e f" . eglot-format-buffer))
  :config
  (setq eglot-autoshutdown t         ; 关闭项目最后一个文件时自动停止 LSP 省内存
        eglot-sync-connect nil       ; 异步连接 LSP，绝不卡死界面
        eglot-events-buffer-config '(:size 20000 :format full))
  ;; 让 Eglot 补全无缝支持 Orderless 空格乱序过滤
  (setq completion-category-overrides
        '((eglot (styles orderless))
          (eglot-capf (styles orderless)))))

;; 2. Flymake：内置语法/类型诊断（配合 M-g f 调用 consult-flymake）
(use-package flymake
  :ensure nil
  :bind (:map flymake-mode-map
              ("C-c e n" . flymake-goto-next-error)
              ("C-c e p" . flymake-goto-prev-error)))

;; 3. Apheleia：保存时异步无感格式化，零阻塞且保持光标位置不跳动
(use-package apheleia
  :init
  (apheleia-global-mode 1))

;; 4. Envrc：基于系统 direnv 实现项目级虚拟环境隔离（兼容 uv / venv / conda / pnpm）
(use-package envrc
  :if (executable-find "direnv")
  :init
  (envrc-global-mode 1))

(provide 'init-eglot)
;;; init-eglot.el ends here
