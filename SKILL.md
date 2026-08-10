---
name: shenlan-trae-remote-office
description: Install, repair, update, or verify Shenlan AI remote office for TRAE CN when an AI历史书 connection bundle or one-time agh_live_ key should route mobile H5 tasks into the local TRAE Agent and return results through a local MCP tool.
---

# 深蓝 TRAE 远程办公

把网页任务送入本机 TRAE CN Agent 模式，并通过本地 MCP 工具回传进度和最终结果。

## 接入流程

1. 确认 TRAE CN 已安装、已登录，当前项目可在 Agent 模式运行；确认 Node.js 20+。
2. 只授权当前项目。一次性 Key 只能临时进入当前进程的 `SHENLAN_AGENT_INTERACTION_KEY`，不得回显、落入项目、日志、截图、Git 或命令参数。
3. Windows 运行 `{baseDir}/scripts/install.ps1`；macOS/Linux 运行 `{baseDir}/scripts/install.sh`。脚本会安装 Skill、核验同步服务、注册 `shenlan-remote-office` MCP 并配置登录自启。
4. 在 TRAE 的“创建智能体”页面新建英文标识为 `shenlan-remote` 的专用智能体，并勾选 MCP 工具 `shenlan-remote-office`；这是当前 TRAE IDE 官方界面要求的一次性绑定。运行 `shenlan-agent status --adapter trae`，检查 H5 状态页在线。
5. 从 H5 发送只读任务。TRAE 必须实际进入 Agent 模式，最后调用 `shenlan_remote_complete`；只有网页收到完整回答才算通过。

## TRAE 专属边界

- Windows 同步服务先用 `trae-cn` 打开授权项目和 Agent 面板，再以受控前台输入调用 `@shenlan-remote`；TRAE 当前未提供官方无头任务 API，执行期间会短暂激活 TRAE 窗口，不得伪装成后台原生接口。
- TRAE 当前没有公开的无界面原生会话续聊 API；网页远程话题保存最近任务，而本机原生会话仍以 TRAE 为准。不得虚构双向原生历史同步。
- MCP 只写入用户私有的本机回传目录，不暴露网络端口，不包含网站 Key。
- TRAE 未启动、未登录、专用智能体未绑定 MCP 或未调用回传工具时必须显示明确错误，不能让网页刷新掉失败消息。

## 更新与撤销

收到新 Key 时重新运行安装脚本。网站撤销后旧服务立即失去领任务能力。卸载时停止 `shenlan-agent` 的 TRAE 服务，并在 TRAE MCP 管理中移除 `shenlan-remote-office`。
