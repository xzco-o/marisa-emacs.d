;;; init-http.el --- FastAPI HTTP/SSE 接口联调（Verb）与轻量 SQL -*- lexical-binding: t; -*-

;; 1. Verb：内嵌在 Org-mode 中的 HTTP/JSON/SSE 联调工具
;; 用法：在 .org 标题上标注 :verb:，按 C-c C-r C-r 发送当前块请求
(use-package verb
  :after org
  :config
  (define-key org-mode-map (kbd "C-c C-r") verb-command-map)
  ;; 默认保留原始响应体，便于检查 FastAPI SSE 的 event:/data: 原始字节流
  (setq verb-auto-kill-response-buffers t
        verb-json-use-mode 'json-ts-mode))

;; 2. 原生 SQL 编辑与交互查询（默认指向 SQLite，便于随时查 EduPilot 测试库）
(use-package sql
  :ensure nil
  :config
  (setq sql-product 'sqlite))

(provide 'init-http)
;;; init-http.el ends here
