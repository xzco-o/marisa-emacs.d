;;; early-init.el --- 首帧渲染前性能优化与 UI 精简 -*- lexical-binding: t; -*-

;; 启动阶段临时拉高 GC 阈值，避免加载大量模块时反复触发垃圾回收
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6)

;; 临时清空文件处理器正则表，减少启动期间 `load`/`require` 的正则匹配开销
(defvar my/default-file-name-handler-alist file-name-handler-alist)
(setq file-name-handler-alist nil)
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq file-name-handler-alist my/default-file-name-handler-alist)))

;; 抑制字号或模式切换引起的 Frame 隐式缩放（借鉴 purcell/emacs.d）
(setq frame-inhibit-implied-resize t
      inhibit-startup-screen t
      inhibit-startup-message t)

;; 在窗口创建前直接禁用菜单栏、工具栏与滚动条，杜绝 GUI 闪烁
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)

;; 静默原生编译的非致命警告，避免弹出干扰窗口
(when (boundp 'native-comp-async-report-warnings-errors)
  (setq native-comp-async-report-warnings-errors 'silent))

;; 显式交由 init.el 控制 package 初始化时机（便于先加载本机代理/镜像）
(setq package-enable-at-startup nil)

;;; early-init.el ends here
