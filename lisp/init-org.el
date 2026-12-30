;;; init-org.el --- 学习计划追踪、排错日志、STAR-V 复盘与 Org-babel 实验 -*- lexical-binding: t; -*-

(use-package org
  :ensure nil
  :bind (("C-c a" . org-agenda)
         ("C-c c" . org-capture)
         ("C-c l" . org-store-link))
  :config
  ;; 1. 笔记目录与状态流转（VERIFIED 表示 Mini-Lab/Harness 已实测通过）
  (setq org-directory (expand-file-name "~/notes")
        org-agenda-files (list (expand-file-name "study-plan.org" org-directory))
        org-log-done 'time
        org-src-preserve-indentation t
        org-edit-src-content-indentation 0
        org-todo-keywords
        '((sequence "TODO(t)" "DOING(i)" "VERIFIED(v)" "|" "DONE(d)")))

  ;; 2. 三合一高频 Capture 模板：周任务 / 故障排查日志 / 面试 STAR-V 卡片
  (setq org-capture-templates
        `(("w" "每周学习与实战任务" entry
           (file+headline ,(expand-file-name "study-plan.org" org-directory) "Weekly Tasks")
           "* TODO %^{任务名称}\n:PROPERTIES:\n:WEEK: %^{所属周次|Week1|Week2|Week3|Week4}\n:CREATED: %U\n:END:\n- 验收标准：%?\n")
          ("b" "故障排查日志" entry
           (file+olp+datetree ,(expand-file-name "study-plan.org" org-directory) "Troubleshooting Log")
           "* %^{故障简述} :bug:\n- *现象*：%?\n- *日志/抓包线索*：\n- *根因定位*：\n- *修复与防回归手段*：\n")
          ("s" "面试 STAR-V 复盘卡片" entry
           (file+headline ,(expand-file-name "study-plan.org" org-directory) "STAR-V Interview Cards")
           "* %^{主题（如：SQL护栏/SSE断包/Harness提升）} :starv:\n- *S (背景约束)*：%?\n- *T (目标指标)*：\n- *A (核心架构)*：\n- *P (踩坑排查)*：\n- *V (Harness 量化结果)*：\n")))

  ;; 3. Org-babel 交互式最小验证实验（支持 Python / SQL / Shell）
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((python . t)
     (sql . t)
     (shell . t)))
  (setq org-confirm-babel-evaluate nil))

(provide 'init-org)
;;; init-org.el ends here
