v1

## User Profile

用户在 Windows / PowerShell 使用 Codex，长期进行中文 OI 算法训练，也使用 MAA 明日方舟助手、GTL 和 FlClash。

## User preferences

- OI 训练先读项目规则、训练记录与技能；默认一次一道题，只给核实的链接、难度和忠于原题的形式化题意，不泄露算法标签、关键观察或解法。旧题按当前主观难度判断，并与官方评级分开。
- 教题默认等待用户尝试、每次一个推进提示；用户要求完整展开时定义变量并逐步讲透，主动转向其他方法时跟随。用户要求补全或 `[debug]` 时保留其思路与码风，最小修改并给完整代码；若做法不正确，说明原因后停止调试，等待用户要求。
- “过了，总结记录吧”时更新训练记录及单题复盘；区分用户报告 AC、提示后完成和独立重做，仅独立重做成功才标已掌握。
- `.in`、`.exe` 和过大文件放 `C:\Users\605\Documents\Output`，不放 Codex；Git 管理且不被忽略的文件默认不额外备份。
- FlClash 订阅优先用“扩展->脚本”；“其他配置都保留”意味着仅做指定增量并保持其他字段和规则顺序。
- 游戏机制、配方与作业适配按具体版本和实际阶段核实，给可操作步骤；静态检查、推算和实战结果分别说明。
- 查找 Google Drive 内容使用已连接的搜索、文件夹列表及读取接口，不默认寻找已废弃的本地同步挂载。 [ad-hoc note]

## General Tips

- Windows 中文文件和脚本优先 UTF-8；技能验证器如遇 GBK 解码错误，使用 `python -X utf8`。
- 检查当前路径和可用来源，勿依赖历史本地云盘路径。 [ad-hoc note]
- 标清已证实与推测；历史快照、未实战方案和未观察的未来事件不可说成已验证。

## What's in Memory

### GTL（本地整合包）

#### 2026-12-25

- 无线 EU 到 AE2 与 MV 电池: `nativeEUToPlatformNative`, `gt6StylePipesCables`, `电池箱`, `钠电池`
  - desc: GTL 1.4.5.0 供电无电流排查与 MV 电池配方比较。
  - learnings: 查电池、红色输出面与线缆连接；成本取决于库存，故障未实机确认。

#### 2026-12-23

- GTL 配方、蒸汽多方块、维护与输出: `H:\GTL`, `gt6StylePipesCables`, `MaintenanceHatchPartMachine`, `MagicEnergyMachine`, `AutoOutputFluidConfigHandler`, 锻铁
  - desc: 版本相关的锻铁路线、蒸汽机器、维护仓、魔法吸取机电力和提取机流体自动输出。
  - learnings: 优先查本地任务书与 JAR；输出方向不等于开启自动输出；部分诊断未获实机确认。

### C:\Users\605\Documents\Codex\2026-11-04\cong

#### 2026-12-24

- FileSync 与 Codex 聊天恢复: `codex-preferences.py`, `legacy_id`, `--infer-projects`, `RawHistory`, `Codex 聊天索引.md`
  - desc: 项目快照重复修复、底层重复项目与历史聊天检索。
  - learnings: 脚本已安装并在副本验证；当时线上四条重复记录仍待退出 Codex 后运行菜单 12 清理，勿称已完成。

### C:\Users\605\Documents\Codex\2026-11-19\z

#### 2026-12-23

- FlClash AI 美国: `main(config)`, `googleAiMatches`, `AI 美国`, Gemini, AI Studio
  - desc: 订阅扩展、域名增量、重命名与 Node 验证。
  - learnings: 避免共享 Google 域名全量分流；本地测试不等于客户端实测。

### OI 训练：MAA OI Assistant 与旧工作目录

#### 2026-12-23

- 项目规则、调试与大文件: `AGENTS.md`, `[debug]`, `CKK`, `Output`, `git rm --cached`, `memory.rmp`
  - desc: 错误做法停止调试、码风、备份与文件放置；核对实际无感叹号项目路径。
  - learnings: 忽略规则不移除已跟踪文件；保留原路径要求路径仍可用。
- 训练续讲与具体题目: GCD 队列, QOJ7895, CF453E, CF438D, P11234, G123913, CF455D, P13270, P17833
  - desc: 均摊证明、整数溢出调试、实际提示及通过后归档。
  - learnings: 分清用户报告 AC 与实际评测；乘法须在计算前提升类型。
- 整数计数与树覆盖: `F_L(m)`, `C(L)`, `floor`, `reroot`, `(s,d)`
  - desc: 连续段排名与树半径覆盖换根讨论。
  - learnings: 树覆盖 O(n log n) 分支合并未完成；公式未经实现验证。
- 选题、复盘和对话衔接: `oi-training`, `训练记录.md`, `训练档案.md`, CF1348F, CF436E, CF429E, 组合技, QOJ
  - desc: 两个工作目录的训练记录、提示规则、旧题难度校准、工作对话交接与比赛情境。
  - learnings: 不把提示后 AC 写成独立掌握；交接不要擅自推进；进行中的比赛情境遵守项目规则。
- 调试与算法教学: ARC232 A, SPFA, QOJ9903, Two Sequences, 树的直径, sparse matrices, midpoint DP
  - desc: 原代码调试、复杂度、证明与具体卡点；区分本地验证与在线评测。
  - learnings: 解释变量的编号和实际位置；Floyd 的中间点集合不限制端点；本项目栈假设以 AGENTS.md 为准。

### C:\Users\605\Documents\Codex\MAA Arknights Assistant!

#### 2026-12-23

- MAA 作业与一图流: `Mon3tr`, 重构体, `skill_usage`, PAT, `copilot-91823`, `SL-MO-1`
  - desc: 作业适配、治疗链、助战、最新练度刷新及验证边界。
  - learnings: 重构体尽早部署并分析血比治疗链；静态验证不等于实战通关。

### C:\Users\605\Documents\Codex\CHAT with GPT 与中文游戏音乐研究

#### 2026-12-23

- BOF22 / BMS 与网易云: `event=152`, `trackIds`, `artist/songs`, `Impression`, Artcore, HOYO-MiX
  - desc: 官方评分规则、完整歌单署名核查、曲风和平台热度排序；含莫菲丝技能伤害计算。
  - learnings: 全量抓歌按 ID 覆盖校验并核对角色；平台热度相同不证明服务端无排序；总伤区分每目标与总计和触发机制。
- 蔚蓝档案音游联动: CHUNITHM, maimai DX, 联动, SEGA
  - desc: 日版官方分批公告与角色查询；曲库会变化，重新核实。
  - learnings: 不把外观分类等同设定年龄；注意地区版本。

### C:\Users\605\Documents\Codex\2026-11-05\b-n

#### 2026-12-23

- GD CSP-S 2026 迷惑行为: `answers`, `//freopen`, GB2312, Floyd, `ijk`, `ikj`
  - desc: 混合编码源码的精选案例与重复现象统计。
  - learnings: 预处理、行拼接和有效 I/O 会使注释匹配误报；按实际中转变量核对 Floyd。

### 其他 Windows 与本地项目

#### 2026-12-23

- Codex 界面与工作流: `canOpenTextSideChat`, `moreDetailsEnabled`, Statsig, `4290238484`
  - desc: 选区侧边聊天、“更多详情”各自的可见性门控。
  - learnings: 旧 LevelDB 缓存不能证明当前账户开关状态。
- 睡眠计划: `SetSuspendState`, `SeShutdownPrivilege`, `NextRunTime`, `Codex-Sleep`
  - desc: Windows 一次性电脑睡眠、精确调度和验证。
  - learnings: 此机器曾报告 30 秒偏移；提前触发并有界等待；注册成功不等于实际睡眠已发生。
- Vitrite / MuMu: `RegisterHotKey`, `MuMuQtBridge`, UIPI, `virtrite 2`
  - desc: 热键、模拟器桥接崩溃及权限问题；含用户确认恢复的版本。
  - learnings: 分别排查钩子、权限和宿主崩溃，勿仅凭适配器状态下结论。
- 米哈游随机跳转: `aha.js`, `aha.wasm`, `location.replace`, `Mulberry32`
  - desc: 公网客户端跳转来源、候选集合、随机机制和触发条件。
  - learnings: 检查实时脚本及 WASM；浏览工具失败不等于站点不可用。
- 生物学与口服生物利用度: epinephrine, lysozyme, Mycoplasma, 抗生素
  - desc: 肾上腺素口服首过代谢，以及细菌细胞壁、溶菌酶和支原体。
  - learnings: 非肽类不等于口服有效；革兰氏阴性菌外膜降低部分药物接触但非绝对屏障。
