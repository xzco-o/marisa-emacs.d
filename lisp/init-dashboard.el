;;; init-dashboard.el --- 雾雨魔理沙双模（独立 & Daemon）启动页模块 -*- lexical-binding: t; -*-

;; 1. 现代图标库（GUI 自动开启，终端无图标字体时自动降级）
(use-package nerd-icons
  :defer t)

;; 2. 可选加载 24-bit 自适应半块字符 Banner（不存在时优雅降级为纯 ASCII）
(require 'marisa-pixel-banner nil t)

;; 3. emacs-dashboard 双模核心配置
(use-package dashboard
  :demand t
  :bind (:map dashboard-mode-map
              ("g" . my/dashboard-refresh-for-current-frame)
              ("c" . (lambda () (interactive) (find-file (expand-file-name "init.el" user-emacs-directory))))
              ("s" . (lambda () (interactive) (find-file (expand-file-name "study-plan.org" org-directory))))
              ("a" . org-agenda-list))
  :init
  (defvar my/marisa-titles
    '("★ 魔法之森研究室 — 普通魔法使的代码工坊 ★"
      "✦ 弹幕就是火力，代码就是炼金术 — Master Spark! ✦"
      "✧ 只是借走看一下，直到死都会好好保管的啦（git clone）✧"
      "☆ Ordinary Magician's Emacs — Ready to Cast ☆")
    "魔理沙风格 Dashboard 主标题候选池。")

  (setq dashboard-banner-logo-title
        (nth (random (length my/marisa-titles)) my/marisa-titles)
        dashboard-center-content t
        dashboard-vertically-center-content t
        dashboard-show-shortcuts t
        dashboard-icon-type 'nerd-icons
        dashboard-heading-shorcut-format " [%s]"
        dashboard-image-banner-max-height 210
        dashboard-image-banner-max-width 420
        dashboard-projects-backend 'project-el
        dashboard-items '((recents   . 5)
                          (projects  . 4)
                          (agenda    . 5)
                          (bookmarks . 3))
        dashboard-agenda-sort-strategy '(time-up)
        dashboard-week-agenda nil
        dashboard-item-names '(("Recent Files:"     . "★ 最近文件 (Recent):")
                               ("Projects:"         . "✦ 魔法工坊 (Projects):")
                               ("Agenda for today:" . "✧ 今日待办 (Agenda):")
                               ("Bookmarks:"        . "☆ 书签锚点 (Bookmarks):"))
        dashboard-set-navigator t
        dashboard-navigator-buttons
        `((("★" "配置入口" "打开 init.el"
            (lambda (&rest _) (find-file (expand-file-name "init.el" user-emacs-directory))))
           ("✦" "学习计划" "打开 ~/notes/study-plan.org"
            (lambda (&rest _) (find-file (expand-file-name "study-plan.org" org-directory))))
           ("✧" "Org Agenda" "查看今日任务与排期"
            (lambda (&rest _) (org-agenda-list)))
           ("☆" "刷新包源" "执行 package-refresh-contents"
            (lambda (&rest _) (package-refresh-contents)))))
        dashboard-set-footer t
        dashboard-footer-icon "✦ "
        dashboard-footer-messages
        '("恋符「マスタースパーク」 — 保持小步提交，别忘了跑 pytest！"
          "普通の魔法使い — 先写 SPEC.md，再让 Codex 动手。"
          "星符「メテオニックシャワー」 — M-s r 搜源码，C-. E 批量重构。"
          "「だぜ！」 — 今天也在魔法之森精进全栈与 Agent 工程。"))

  (defun my/dashboard-configure-for-frame (&optional frame)
    "按当前 Frame 类型动态切换 PNG（GUI）与 24-bit 半块/ASCII（终端）Banner。"
    (with-selected-frame (or frame (selected-frame))
      (let* ((gui (display-graphic-p))
             (png (expand-file-name "banners/marisa-banner.png" user-emacs-directory))
             (ph  (expand-file-name "banners/marisa-halfblock-placeholder.txt" user-emacs-directory))
             (txt (expand-file-name "banners/marisa-banner.txt" user-emacs-directory)))
        (setq dashboard-display-icons-p gui
              dashboard-set-heading-icons gui
              dashboard-set-file-icons gui
              dashboard-startup-banner
              (cond
               ((and gui (image-type-available-p 'png) (file-exists-p png)) png)
               ((and (not gui) (featurep 'marisa-pixel-banner) (file-exists-p ph)) ph)
               ((file-exists-p txt) txt)
               (t 'official))))))

  (defun my/dashboard-refresh-for-current-frame ()
    "按当前窗口类型刷新 Dashboard（解决 Daemon 下 GUI 与终端交替打开的显示同步）。"
    (interactive)
    (my/dashboard-configure-for-frame)
    (dashboard-refresh-buffer)
    (when (and (not (display-graphic-p))
               (fboundp 'my/dashboard-replace-with-halfblock-banner))
      (my/dashboard-replace-with-halfblock-banner)))

  :config
  ;; 终端渲染完成后自动将占位符替换为自适应 24-bit 半块字符画
  (when (fboundp 'my/dashboard-replace-with-halfblock-banner)
    (add-hook 'dashboard-after-initialize-hook
              (lambda ()
                (unless (display-graphic-p)
                  (my/dashboard-replace-with-halfblock-banner)))))

  ;; 双模启动分流：Daemon 用 initial-buffer-choice（不影响 emacsclient <file>），独立启动走原 Hook
  (if (daemonp)
      (setq initial-buffer-choice
            (lambda ()
              (my/dashboard-configure-for-frame)
              (dashboard-open)
              (when (and (not (display-graphic-p))
                         (fboundp 'my/dashboard-replace-with-halfblock-banner))
                (my/dashboard-replace-with-halfblock-banner))
              (get-buffer dashboard-buffer-name)))
    (my/dashboard-configure-for-frame)
    (dashboard-setup-startup-hook)))

(provide 'init-dashboard)
;;; init-dashboard.el ends here
