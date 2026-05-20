#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$ROOT/runtime"
cat "$ROOT"/linuxqq/linuxqq-optQQ.tar.gz.part-* > "$ROOT/runtime/linuxqq-optQQ.tar.gz"
cat "$ROOT"/llbot/llbot-runtime.tar.gz.part-* > "$ROOT/runtime/llbot-runtime.tar.gz"
cp "$ROOT"/xvfb/xvfb-root.tar.gz "$ROOT/runtime/xvfb-root.tar.gz"
mkdir -p "$ROOT/runtime/linuxqq" "$ROOT/runtime/llbot" "$ROOT/runtime/xvfb-root"
tar -xzf "$ROOT/runtime/linuxqq-optQQ.tar.gz" -C "$ROOT/runtime/linuxqq"
tar -xzf "$ROOT/runtime/llbot-runtime.tar.gz" -C "$ROOT/runtime/llbot"
tar -xzf "$ROOT/runtime/xvfb-root.tar.gz" -C "$ROOT/runtime/xvfb-root"
echo "restored under $ROOT/runtime"
