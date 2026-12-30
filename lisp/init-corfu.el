;;; init-corfu.el --- 现代轻量代码内联补全（Corfu + Cape） -*- lexical-binding: t; -*-

;; 1. Corfu：复用 Emacs 原生 completion-at-point，体积小、响应快
(use-package corfu
  :init
  (global-corfu-mode 1)
  :config
  (setq corfu-auto t                 ; 输入时自动弹出补全
        corfu-auto-delay 0.15        ; 150ms 触发，兼顾流畅与防抖
        corfu-auto-prefix 2          ; 输入 2 个字符后触发
        corfu-cycle t                ; 上下键循环选择
        corfu-preselect 'prompt)     ; 回车默认提交已输入文本，防误选
  ;; 开启悬浮文档弹窗（查看函数签名与 Docstring）
  (when (fboundp 'corfu-popupinfo-mode)
    (corfu-popupinfo-mode 1)
    (setq corfu-popupinfo-delay '(0.4 . 0.2))))

;; 2. Cape：为原生补全追加文件路径与当前缓冲区词条来源
(use-package cape
  :init
  (add-to-list 'completion-at-point-functions #'cape-file)
  (add-to-list 'completion-at-point-functions #'cape-dabbrev))

(provide 'init-corfu)
;;; init-corfu.el ends here
