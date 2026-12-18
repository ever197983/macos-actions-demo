# macOS Actions Demo

一个用于验证 GitHub Actions macOS 托管运行器的最小示例。

## 工作流

[macOS CI](.github/workflows/macos.yml) 会在以下情况运行：

- 推送到 `main` 分支；
- 向仓库提交 Pull Request；
- 在 Actions 页面手动触发（`workflow_dispatch`）。

任务使用 `runs-on: macos-latest`，检出代码后运行 [hello-macos.sh](hello-macos.sh)，检查系统是否为 macOS，并验证临时文件写入和内容读取。

## 手动运行

1. 打开仓库的 **Actions** 页面。
2. 选择 **macOS CI**。
3. 点击 **Run workflow**，选择 `main` 分支并确认。

也可以在 macOS 本地运行：

```bash
bash ./hello-macos.sh
```
