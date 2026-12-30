;;; init-treesitter.el --- 原生 Tree-sitter 语法映射与安全降级 -*- lexical-binding: t; -*-

(when (and (fboundp 'treesit-available-p) (treesit-available-p))
  (require 'treesit)
  ;; 1. 声明全栈与 AI Agent 栈所需的官方 Tree-sitter 语法源
  (setq treesit-language-source-alist
        '((python     "https://github.com/tree-sitter/tree-sitter-python")
          (typescript "https://github.com/tree-sitter/tree-sitter-typescript" "master" "typescript/src")
          (tsx        "https://github.com/tree-sitter/tree-sitter-typescript" "master" "tsx/src")
          (javascript "https://github.com/tree-sitter/tree-sitter-javascript" "master" "src")
          (json       "https://github.com/tree-sitter/tree-sitter-json")
          (css        "https://github.com/tree-sitter/tree-sitter-css")
          (bash       "https://github.com/tree-sitter/tree-sitter-bash")
          (yaml       "https://github.com/ikatyang/tree-sitter-yaml")
          (sql        "https://github.com/DerekStride/tree-sitter-sql" "gh-pages")))

  ;; 2. 防御性模式重映射：仅在对应共享库已安装时才切换到 *-ts-mode，否则自动降级
  (dolist (pair '((python . (python-mode . python-ts-mode))
                  (javascript . (js-mode . js-ts-mode))
                  (json . (js-json-mode . json-ts-mode))
                  (css . (css-mode . css-ts-mode))
                  (bash . (sh-mode . bash-ts-mode))))
    (when (treesit-ready-p (car pair) t)
      (add-to-list 'major-mode-remap-alist (cdr pair))))

  ;; 3. 一键安装全部缺失的 Tree-sitter 语法共享库（需本地有 gcc/cc）
  (defun my/treesit-install-all ()
    "检查并自动编译安装 `treesit-language-source-alist' 中缺失的语法库。"
    (interactive)
    (dolist (entry treesit-language-source-alist)
      (let ((lang (car entry)))
        (unless (treesit-ready-p lang t)
          (message "正在安装 Tree-sitter 语法库: %s ..." lang)
          (treesit-install-language-grammar lang))))
    (message "全部 Tree-sitter 语法库检查/安装完成。")))

(provide 'init-treesitter)
;;; init-treesitter.el ends here
