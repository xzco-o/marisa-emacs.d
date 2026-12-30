;;; init-web.el --- TypeScript / React (TSX) / Web 前端联调 -*- lexical-binding: t; -*-

;; 1. 仅在 Tree-sitter grammar 就绪时将 .ts/.tsx 关联到原生 ts-mode
(when (and (fboundp 'treesit-ready-p) (treesit-ready-p 'typescript t))
  (add-to-list 'auto-mode-alist '("\\.ts\\'" . typescript-ts-mode))
  (add-hook 'typescript-ts-mode-hook #'eglot-ensure))

(when (and (fboundp 'treesit-ready-p) (treesit-ready-p 'tsx t))
  (add-to-list 'auto-mode-alist '("\\.tsx\\'" . tsx-ts-mode))
  (add-hook 'tsx-ts-mode-hook #'eglot-ensure))

(add-hook 'js-ts-mode-hook #'eglot-ensure)

;; 2. 统一前端缩进为 2 空格
(setq js-indent-level 2
      typescript-ts-mode-indent-offset 2
      css-indent-offset 2)

;; 3. 保存时由 Apheleia 异步调用 Prettier 格式化
(with-eval-after-load 'apheleia
  (when (executable-find "prettier")
    (setf (alist-get 'typescript-ts-mode apheleia-mode-alist) 'prettier-typescript)
    (setf (alist-get 'tsx-ts-mode apheleia-mode-alist) 'prettier-typescript)
    (setf (alist-get 'js-ts-mode apheleia-mode-alist) 'prettier-javascript)
    (setf (alist-get 'json-ts-mode apheleia-mode-alist) 'prettier-json)
    (setf (alist-get 'css-ts-mode apheleia-mode-alist) 'prettier-css)))

(provide 'init-web)
;;; init-web.el ends here
