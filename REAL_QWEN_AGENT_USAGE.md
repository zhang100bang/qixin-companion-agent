# 栖心 Qixin 真实 Qwen 版使用说明

优先使用文件夹：

`outputs/qixin_qwen_live_agent`

## 本机运行

1. 进入 `qixin_qwen_live_agent` 文件夹。
2. 复制 `.env.local.template` 为 `.env.local`。
3. 在 `.env.local` 中填写阿里云 API Key：

```text
DASHSCOPE_API_KEY=你的阿里云APIKey
QWEN_MODEL=qwen3.7-plus
PORT=8787
```

4. 双击 `start_live_agent.cmd`。
5. 浏览器打开 `http://127.0.0.1:8787`。

## 没有 API Key 时

仍可打开页面，但系统会使用本地降级回复。要做到“像真人一样持续理解随机对话”，必须配置 Qwen API Key。

## 提交说明

课程提交时建议提交：

- `topic14_companion_robot_paper_v3.docx`
- `topic14_companion_robot_paper_v3.pdf`
- `qixin_qwen_live_agent` 文件夹或压缩包
- 部署后的公网 URL

公网部署时不要把 API Key 放到前端页面里，必须放到后端环境变量中。
