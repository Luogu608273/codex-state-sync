v1

## User Profile

用户在 Windows / PowerShell 环境使用 FlClash 订阅扩展，并关注增量更改与保留原配置。

## User preferences

- FlClash 订阅配置优先使用覆写或“扩展->脚本”，不要直接修改订阅；按实际版本核对入口。
- 用户要求“其他配置都保留”时，只做指定增量，保留原节点、分组、规则顺序及其他字段；后续需求扩展既有脚本。
- 查找 Google Drive 内容使用已连接的搜索、文件夹列表及读取接口，不默认寻找已废弃的本地同步挂载。 [ad-hoc note]

## General Tips

- 检查当前路径和可用来源，勿依赖历史本地云盘路径。 [ad-hoc note]
- 筛选大型工具结果后再输出，避免打印 GitHub recursive tree 全量内容。

## What's in Memory

### C:\Users\605\Documents\Codex\2026-11-19\z

#### 2026-12-23

- FlClash AI 美国分流与订阅扩展脚本: FlClash, 扩展->脚本, main(config), AI 美国, ChatGPT, Gemini, AI Studio, googleAiMatches
  - desc: 订阅扩展脚本、AI 域名增量和组名变更的偏好、实现与验证；工作目录内有原脚本路径。
  - learnings: 前置新增规则并保留原配置；使用 Node 对比和重复执行测试；避免共享 Google 域名全量分流，本地验证不等于客户端实测。
