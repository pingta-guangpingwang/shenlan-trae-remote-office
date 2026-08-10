# 深蓝 TRAE 远程办公 Skill

这是 AI历史书智能体工作台的 TRAE CN 专用开源接入 Skill。它注册本机 `shenlan-remote-office` MCP，并把网页任务交给绑定该 MCP 的 `shenlan-remote` 专用智能体。由于当前公开版 TRAE 没有等价于 Codex App Server 的无界面任务接口，Windows 执行时会短暂激活 TRAE 前台窗口；项目文件和网站一次性 Key不会进入公开仓库。

第一次使用需要在 TRAE “创建智能体”页面建立 `shenlan-remote` 并勾选 `shenlan-remote-office` MCP。完整步骤、安全边界和验收方法见 [SKILL.md](./SKILL.md)。

- 网站入口：<https://ailishishu.com/agents/>
- 接入文档：<https://ailishishu.com/agents/docs/>
- TRAE MCP 文档：<https://forum.trae.cn/t/topic/65>
- License：MIT
