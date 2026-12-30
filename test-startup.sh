#!/usr/bin/env bash
# test-startup.sh —— 无头验证 Emacs 配置是否存在语法、加载顺序或依赖错误
# 用法：
#   ./test-startup.sh            # 标准完整加载检测
#   ./test-startup.sh --offline  # 离线模式（跳过缺失包自动下载，仅测加载逻辑）
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ "${1:-}" == "--offline" ]]; then
  export EMACS_NO_ENSURE=1
fi

echo "==> 开始检测 Emacs 配置目录: ${SCRIPT_DIR}"
emacs --batch --debug-init \
  --eval "(let ((debug-on-error t)
                (user-emacs-directory \"${SCRIPT_DIR}/\"))
            (load-file (expand-file-name \"early-init.el\" user-emacs-directory))
            (load-file (expand-file-name \"init.el\" user-emacs-directory))
            (message \"==> Startup test PASSED in %s (Emacs %s)\"
                     (emacs-init-time) emacs-version))"
