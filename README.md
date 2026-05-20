# buchongbao runtime pack

这个仓库用于补充 LinuxQQ + LLOneBot 运行所需文件。

## 内容

- `linuxqq/`：LinuxQQ 的 `/opt/QQ` 打包分片
- `llbot/`：LLOneBot/llbot 运行分片
- `xvfb/`：无桌面环境所需的 xvfb 基础文件
- `scripts/restore-runtime.sh`：把分片还原成可用目录

## 还原方式

```bash
bash scripts/restore-runtime.sh
```

还原后会得到：

- `runtime/linuxqq/opt/QQ`
- `runtime/llbot/llbot`
- `runtime/xvfb-root`

## 注意

- 这些包体积较大。
- 分片文件名均为 `*.part-XX`，请不要改名。
- 本仓库只补运行时，不包含你的机器人业务源码。
