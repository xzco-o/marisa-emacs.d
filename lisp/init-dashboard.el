;;; init-dashboard.el --- 雾雨魔理沙主题轻量启动页模块 -*- lexical-binding: t; -*-

;; 1. 现代图标库 nerd-icons（替代过时的 all-the-icons）
;; 仅在图形界面或显式开启 Nerd Font 时启用，终端无图标字体时自动降级为纯星辰符号
(use-package nerd-icons
  :defer t)

;; 2. emacs-dashboard 主配置
(use-package dashboard
  :demand t
  :bind (:map dashboard-mode-map
              ("g" . dashboard-refresh-buffer)
              ("c" . (lambda () (interactive) (find-file (expand-file-name "init.el" user-emacs-directory))))
              ("s" . (lambda () (interactive) (find-file (expand-file-name "study-plan.org" org-directory))))
              ("a" . org-agenda-list))
  :init
  ;; 启动页标题：随机展示魔理沙风格短句
  (defvar my/marisa-titles
    '("★ 魔法之森研究室 — 普通魔法使的代码工坊 ★"
      "✦ 弹幕就是火力，代码就是炼金术 — Master Spark! ✦"
      "✧ 只是借走看一下，直到死都会好好保管的啦（git clone）✧"
      "☆ Ordinary Magician's Emacs — Ready to Cast ☆")
    "魔理沙风格 Dashboard 主标题候选池。")

  (setq dashboard-banner-logo-title
        (nth (random (length my/marisa-titles)) my/marisa-titles))

  ;; Banner 双模配置：默认使用纯文本魔女帽 ASCII Art，终端/GUI 开箱即美
  (let ((ascii-banner (expand-file-name "banners/marisa-banner.txt" user-emacs-directory)))
    (setq dashboard-startup-banner
          (if (file-exists-p ascii-banner) ascii-banner 'official)))

  ;; [可选] 若想在 GUI Emacs 下自动切换为透明背景 PNG/SVG 立绘，取消下面三行注释并放入图片即可：
  ;; (when (display-graphic-p)
  ;;   (let ((img (expand-file-name "banners/marisa-pixel.png" user-emacs-directory)))
  ;;     (when (file-exists-p img) (setq dashboard-startup-banner img))))

  ;; 居中排版与优雅降级：GUI 默认开 nerd-icons，emacs -nw 默认用星辰符号（若终端装了 Nerd Font 可改为 t）
  (setq dashboard-center-content t
        dashboard-vertically-center-content t
        dashboard-show-shortcuts t
        dashboard-icon-type 'nerd-icons
        dashboard-display-icons-p (display-graphic-p)
        dashboard-set-heading-icons (display-graphic-p)
        dashboard-set-file-icons (display-graphic-p)
        dashboard-heading-shorcut-format " [%s]"
        dashboard-item-names '(("Recent Files:"  . "★ 最近文件 (Recent):")
                               ("Projects:"      . "✦ 魔法工坊 (Projects):")
                               ("Agenda for today:" . "✧ 今日待办 (Agenda):")
                               ("Bookmarks:"     . "☆ 书签锚点 (Bookmarks):")))

  ;; 绑定内置 project.el（拒绝重型 projectile）
  (setq dashboard-projects-backend 'project-el)

  ;; 严格控制各区块条数，确保 24~40 行终端一屏展示无滚动溢出
  (setq dashboard-items '((recents   . 5)
                          (projects  . 4)
                          (agenda    . 5)
                          (bookmarks . 3))
        dashboard-agenda-sort-strategy '(time-up)
        dashboard-week-agenda nil)

  ;; 实用 Navigator 快捷导航入口（零鼠标，Tab/回车直达）
  (setq dashboard-set-navigator t
        dashboard-navigator-buttons
        `((("★" "配置入口" "打开 init.el"
            (lambda (&rest _) (find-file (expand-file-name "init.el" user-emacs-directory))))
           ("✦" "学习计划" "打开 ~/notes/study-plan.org"
            (lambda (&rest _) (find-file (expand-file-name "study-plan.org" org-directory))))
           ("✧" "Org Agenda" "查看今日任务与排期"
            (lambda (&rest _) (org-agenda-list)))
           ("☆" "刷新包源" "执行 package-refresh-contents"
            (lambda (&rest _) (package-refresh-contents))))))

  ;; 随机页脚台词与星辰图标
  (setq dashboard-set-footer t
        dashboard-footer-icon "✦ "
        dashboard-footer-messages
        '("恋符「マスタースパーク」 — 保持小步提交，别忘了跑 pytest！"
          "普通の魔法使い — 先写 SPEC.md，再让 Codex 动手。"
          "星符「メテオニックシャワー」 — M-s r 搜源码，C-. E 批量重构。"
          "「だぜ！」 — 今天也在魔法之森精进全栈与 Agent 工程。"))

  :config
  ;; 常规终端/GUI 启动挂载
  (dashboard-setup-startup-hook)

  ;; 完整兼容 emacs --daemon / emacsclient（按需启用，不影响普通 emacs -nw 启动）
  (when (daemonp)
    (setq initial-buffer-choice (lambda () (get-buffer-create dashboard-buffer-name)))))

(provide 'init-dashboard)
;;; init-dashboard.el ends here
