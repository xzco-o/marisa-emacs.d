;;; init-python.el --- Python / LangGraph / Harness 开发与编译排错 -*- lexical-binding: t; -*-

;; 1. 自动为 Python 文件启用 Eglot，并优先绑定 basedpyright-langserver
(add-hook 'python-mode-hook #'eglot-ensure)
(add-hook 'python-ts-mode-hook #'eglot-ensure)

(with-eval-after-load 'eglot
  (when (executable-find "basedpyright-langserver")
    (add-to-list 'eglot-server-programs
                 '((python-mode python-ts-mode) . ("basedpyright-langserver" "--stdio")))))

;; 2. 使用 ruff 进行异步保存格式化（需先执行 uv tool install ruff）
(with-eval-after-load 'apheleia
  (when (executable-find "ruff")
    (setf (alist-get 'python-mode apheleia-mode-alist) 'ruff)
    (setf (alist-get 'python-ts-mode apheleia-mode-alist) 'ruff)))

;; 3. 让 compilation-mode 正确渲染 pytest/uv 的 ANSI 彩色日志并自动滚到首条报错
(require 'ansi-color)
(add-hook 'compilation-filter-hook #'ansi-color-compilation-filter)
(setq compilation-scroll-output 'first-error)

;; 4. 快捷命令：在项目根目录一键运行 pytest 或 Harness 评测脚本
(defun my/python-run-pytest ()
  "在当前项目根目录运行 pytest，报错行可用 M-g n / M-g p 直接跳转。"
  (interactive)
  (let* ((proj (project-current t))
         (default-directory (project-root proj))
         (cmd (if (executable-find "uv") "uv run pytest -q" "pytest -q")))
    (compile cmd)))

(defun my/python-run-harness ()
  "在当前项目根目录运行 evals/run_eval.py 评测脚本。"
  (interactive)
  (let* ((proj (project-current t))
         (default-directory (project-root proj))
         (cmd (if (executable-find "uv")
                  "uv run python evals/run_eval.py"
                "python evals/run_eval.py")))
    (compile cmd)))

(dolist (hook '(python-mode-hook python-ts-mode-hook))
  (add-hook hook
            (lambda ()
              (local-set-key (kbd "C-c t t") #'my/python-run-pytest)
              (local-set-key (kbd "C-c t h") #'my/python-run-harness))))

(provide 'init-python)
;;; init-python.el ends here
