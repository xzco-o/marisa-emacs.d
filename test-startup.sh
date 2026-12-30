#!/usr/bin/env bash
# test-startup.sh —— 双模自动化自检（Batch 静态加载 + 独立命名 Daemon 客户端连通性）
# 用法：
#   ./test-startup.sh               # 完整双模检测（Batch + Daemon + emacsclient）
#   ./test-startup.sh --offline     # 离线模式（跳过缺失包自动下载）
#   ./test-startup.sh --batch-only  # 仅运行 Batch 冷启动检测
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOCKET_NAME="emacs-test-$$"
RUN_DAEMON=1
DAEMON_STARTED=0

for arg in "$@"; do
  case "$arg" in
    --offline)    export EMACS_NO_ENSURE=1 ;;
    --batch-only) RUN_DAEMON=0 ;;
    *)
      echo "未知参数: $arg (支持 --offline, --batch-only)" >&2
      exit 2
      ;;
  esac
done

cleanup() {
  if [[ "$DAEMON_STARTED" -eq 1 ]]; then
    emacsclient -s "${SOCKET_NAME}" --eval '(kill-emacs)' >/dev/null 2>&1 || true
  fi
}
trap cleanup EXIT

echo "==> [1/2] Batch 模式冷启动检测: ${SCRIPT_DIR}"
emacs --batch --debug-init \
  --eval "(let ((debug-on-error t)
                (user-emacs-directory \"${SCRIPT_DIR}/\"))
            (load-file (expand-file-name \"early-init.el\" user-emacs-directory))
            (load-file (expand-file-name \"init.el\" user-emacs-directory))
            (message \"==> [1/2] Batch test PASSED in %s (Emacs %s)\"
                     (emacs-init-time) emacs-version))"

if [[ "$RUN_DAEMON" -eq 0 ]]; then
  exit 0
fi

echo "==> [2/2] 启动隔离命名 Daemon (${SOCKET_NAME}) 并检测 emacsclient 连通性..."
emacs --init-directory="${SCRIPT_DIR}" --daemon="${SOCKET_NAME}" --debug-init
DAEMON_STARTED=1

RESULT=$(emacsclient -s "${SOCKET_NAME}" --eval '
  (let ((ok (and (daemonp)
                 (featurep (quote init-dashboard))
                 (featurep (quote init-eglot))
                 (featurep (quote init-org))
                 (member (quote marisa) custom-enabled-themes))))
    (if ok
        (format "OK (PID=%d, init=%s)" (emacs-pid) (emacs-init-time))
      (error "核心模块或 marisa 主题未正确加载")))')

echo "==> [2/2] Daemon & emacsclient test PASSED: ${RESULT}"
