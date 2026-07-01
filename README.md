# 栖心 Qixin - GitHub Pages 静态发布版

这是 AI4S 第 14 题“陪聊机器人，详细的人格设定和隐私数据处理”的 GitHub Pages 发布包。

## 文件说明

- `index.html`：GitHub Pages 首页，直接展示陪聊机器人演示。
- `paper.pdf`：课程论文 PDF。
- `REAL_QWEN_AGENT_USAGE.md`：真实接入阿里云 Qwen 的说明。
- `.nojekyll`：让 GitHub Pages 按普通静态站点发布。

## 发布到 GitHub Pages

1. 在 GitHub 新建一个公开仓库，例如 `qixin-companion-agent`。
2. 上传本文件夹里的全部文件到仓库根目录。
3. 打开仓库 `Settings`。
4. 进入 `Pages`。
5. `Build and deployment` 选择 `Deploy from a branch`。
6. Branch 选择 `main`，Folder 选择 `/root`。
7. 保存后等待 1-3 分钟。
8. 得到类似下面的 URL：

```text
https://你的GitHub用户名.github.io/qixin-companion-agent/
```

## 重要说明

GitHub Pages 是静态网站，不能安全保存阿里云 API Key，也不能运行 Node 后端。

因此：

- 本目录适合用于课程要求中的免费 Web URL 展示。
- 真正接入 `qwen3.7-plus` 的版本在 `qixin_qwen_live_agent` 文件夹，需要部署到能运行 Node 的服务器或云函数。
- 不要把 DashScope API Key 写进 `index.html`。
