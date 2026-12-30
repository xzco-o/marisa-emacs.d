;;; init-ai.el --- Buffer 内轻量 AI 辅助（gptel，仅用于读源码与局部答疑） -*- lexical-binding: t; -*-

;; 分工边界：跨文件改代码/写单测交给终端 Codex CLI；
;; gptel 仅用于在 Buffer 内选中源码段就地解释原理、分析报错栈或起草 SQL/Pydantic 片段。
(use-package gptel
  :bind (("C-c g s" . gptel-send)  ; 将选中区域或当前上下文发给 LLM 流式回复
         ("C-c g m" . gptel-menu)  ; 临时切换模型、系统提示词或输出目标
         ("C-c g c" . gptel))      ; 打开独立轻量对话 Buffer
  :config
  (setq gptel-default-mode 'org-mode
        ;; 密钥从环境变量动态读取（如 OPENAI_API_KEY），绝不硬编码进仓库
        gptel-api-key (lambda () (or (getenv "OPENAI_API_KEY") ""))))

(provide 'init-ai)
;;; init-ai.el ends here
