;;; init.el --- 模块化 Emacs 入口与生命周期调度 -*- lexical-binding: t; -*-

;; 1. 最低版本防御检查（原生 use-package / treesit / eglot 需 Emacs 29+）
(when (version< emacs-version "29.1")
  (error "当前配置需要 Emacs 29.1 及以上版本（推荐 Emacs 30/31），当前版本为 %s" emacs-version))

;; 2. 将 lisp/ 目录加入加载路径
(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

;; 注册自定义 themes/ 目录并加载雾雨魔理沙主题
(add-to-list 'custom-theme-load-path (expand-file-name "themes" user-emacs-directory))
(load-theme 'marisa t)

;; 3. 加载本机前置配置（gitignored：代理环境变量、ELPA 镜像源、字体或 PATH 修正）
(require 'init-preload-local nil t)

;; 4. 初始化内置 package.el（若本机前置配置未覆盖源，默认使用清华 ELPA 镜像）
(require 'package)
(unless (assoc "melpa" package-archives)
  (setq package-archives
        '(("gnu"    . "https://mirrors.tuna.tsinghua.edu.cn/elpa/gnu/")
          ("nongnu" . "https://mirrors.tuna.tsinghua.edu.cn/elpa/nongnu/")
          ("melpa"  . "https://mirrors.tuna.tsinghua.edu.cn/elpa/melpa/"))))
(package-initialize)
(unless (or package-archive-contents (getenv "EMACS_NO_ENSURE"))
  (package-refresh-contents))

;; 5. 配置内置 use-package（开启延迟加载与耗时统计，便于 M-x use-package-report 排查）
(require 'use-package)
(setq use-package-always-ensure (not (getenv "EMACS_NO_ENSURE"))
      use-package-always-defer t
      use-package-compute-statistics t)

;; 6. 启动完成后恢复合理 GC 策略（16MB + 空闲 15 秒 GC）并放大 LSP 进程读取缓存
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 16 1024 1024)
                  gc-cons-percentage 0.1
                  read-process-output-max (* 1024 1024))
            (run-with-idle-timer 15 t #'garbage-collect)))

;; 7. 按严格依赖顺序加载 13 个高内聚核心模块
(dolist (mod '(init-base
               init-minibuffer
               init-windows
               init-editing
               init-treesitter
               init-corfu
               init-eglot
               init-python
               init-web
               init-http
               init-git
               init-org
               init-ai
               init-dashboard))
  (require mod))

;; 8. 隔离 M-x customize 写入，避免污染 init.el
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(when (file-exists-p custom-file)
  (load custom-file 'noerror 'nomessage))

;; 9. 加载本机最终覆盖配置（gitignored）
(require 'init-local nil t)

;;; init.el ends here
