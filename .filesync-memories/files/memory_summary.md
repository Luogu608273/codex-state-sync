v1

## User Profile

用户在 Windows / PowerShell 使用 Codex，长期进行中文 OI 算法训练，也使用 MAA 明日方舟助手、GTL 和 FlClash。

## User preferences

- 字符串选题限定“AC 自动机和 KMP”，说“下一题吧”时在范围内直接出题，除非用户改变范围。
- OI 训练先读项目规则、训练记录与技能；默认一次一道题，只给核实的链接、难度和忠于原题的形式化题意，不泄露算法标签、关键观察或解法。旧题按当前主观难度判断，并与官方评级分开。
- 教题默认等待用户尝试、每次一个推进提示；用户要求完整展开时定义变量并逐步讲透，主动转向其他方法时跟随。用户要求补全或 `[debug]` 时保留其思路与码风，最小修改并给完整代码；若做法不正确，说明原因后停止调试，等待用户要求。
- “过了，总结记录吧”时更新训练记录及单题复盘；区分用户报告 AC、提示后完成和独立重做，仅独立重做成功才标已掌握。
- `.in`、`.exe` 和过大文件放 `C:\Users\605\Documents\Output`，不放 Codex；Git 管理且不被忽略的文件默认不额外备份。
- OI 选题时训练记录未命中不代表没做过；设计部分分时考虑有实际降难效果的性质分，并区分自拟与官方评测。
- GTL 方案考虑共享资源和用户指定的和平模式、实际阶段；过滤器等操作给具体 GUI 步骤，未实测的方案标明。
- FlClash 订阅优先用“扩展->脚本”；“其他配置都保留”意味着仅做指定增量并保持其他字段和规则顺序。
- 用户明确要求“回答是或否”时只答是或否；要求更换方向或缩小测试范围时立即跟随。
- 窗口工具尽量后台操作；视觉效果需用户确认，API 返回成功不能代替画面验证。
- 游戏机制、配方与作业适配按具体版本和实际阶段核实，给可操作步骤；静态检查、推算和实战结果分别说明。GTL 可直接读取最新 FTB 存档，结合用户已完成设备规划，核对中文机器名与档位。
- 查找 Google Drive 内容使用已连接的搜索、文件夹列表及读取接口，不默认寻找已废弃的本地同步挂载。 [ad-hoc note]

## General Tips

- Windows 中文文件和脚本优先 UTF-8；技能验证器如遇 GBK 解码错误，使用 `python -X utf8`。
- 检查当前路径和可用来源，勿依赖历史本地云盘路径。 [ad-hoc note]
- 标清已证实与推测；历史快照、未实战方案和未观察的未来事件不可说成已验证。

## What's in Memory

详细步骤和来源见 [MEMORY.md](MEMORY.md)。

### GTL（本地整合包）

#### 2026-12-29

- 发电阵列蒸汽限量: `基础蒸汽轮机`, `计数过滤器`, `LaserIO`, `KEEP_EXACT`, `mB/t`
  - desc: 四台与十六台耗汽、共享蒸汽库存和过滤器 GUI；适用于本地 GTL。
  - learnings: 目标库存与源端保留量分别配置；吞吐和阵列档位需核实，推算未实机验证。
- 和平模式下界之星与屠宰场: `炽焰之啄颅剑`, `屠宰场`, `nether_star_dust`, `GravityCondition`
  - desc: 骷髅头掉落、回路和和平模式下的星粉路线。
  - learnings: 虚拟模式缺玩家击杀掉落；无重力及当前阶段前置尚未证实。
- FTB 存档与 HV 进度: `FTB Quests`, `task_progress`, `gtceu:hv_assembler`, `超净维护仓`, `HV 涡轮机`
  - desc: 读取最新存档规划蒸汽机器、HV 组装与发电；区分近似中文名称。
  - learnings: 任务完成不等于设备已搭建；按实际蒸汽和无线余额决定扩容，供电建议未实测。

#### 2026-12-28

- 无线接收器和 AE2 流体输入: `WirelessEnergyReceiveCover`, `canAttach`, `ME接口`, `流体存储元件`, `15.4.10`
  - desc: 普通能源仓接收器安装替代接法，及向 ME 接口推送流体的方案。
  - learnings: 机壳 1A / 电池箱方案来自任务书；覆盖板兼容性及流体接法未实机验证。
- 黑青铜与冷却: `黑青铜`, `琥珀金`, `ChemicalBathRecipes`, `真空冷冻机`
  - desc: 混合、烧炼与材料特定冷却路线；配方未在游戏中验证。
  - learnings: 不可把其他热锭的化学浴配方推广到黑青铜。
- 无线物品传输覆盖板: `wireless_item_transfer_cover`, `GTMThings`, `潜行右键`
  - desc: 绑定目标容器、安装及解除绑定；本地中文 JAR 已核对，未实机验证。

#### 2026-12-23

- GTL 配方、蒸汽多方块、维护与输出: `H:\GTL`, `gt6StylePipesCables`, `MaintenanceHatchPartMachine`, `MagicEnergyMachine`, `AutoOutputFluidConfigHandler`, 锻铁
  - desc: 版本相关的锻铁路线、蒸汽机器、维护仓、魔法吸取机电力和提取机流体自动输出。
  - learnings: 优先查本地任务书与 JAR；输出方向不等于开启自动输出；部分诊断未获实机确认。

### C:\Users\605\Documents\Codex\2026-11-13\d-2

#### 2026-12-28

- Windows 高内存诊断: `PcaSvc`, `WpnUserService`, `RAMMap`, `Driver Locked`, `MuMuVMMManage`
  - desc: 服务进程句柄、通知服务及 MuMu 锁页的区分与前后验证。
  - learnings: 服务重启收益随现场变化；先核实状态，Unused 的 Free/Zeroed 可复用。

### C:\Users\605\Documents\Codex\2026-11-04\cong

#### 2026-12-28

- FileSync 聊天列表修复与清单: `RepairChatList`, `preview`, `RawHistory.chain`, `.filesync-chat-list.json`, `missing_raw_log`
  - desc: 可读聊天的空预览修复、同步清单与恢复后缺失报告。
  - learnings: 菜单 16 可在线修预览，菜单 10 完整恢复需退出；零缺失仅相对于已有清单。

### C:\Users\605\Documents\Codex\2026-11-19\z

#### 2026-12-23

- FlClash AI 美国: `main(config)`, `googleAiMatches`, `AI 美国`, Gemini, AI Studio
  - desc: 订阅扩展、域名增量、重命名与 Node 验证。
  - learnings: 避免共享 Google 域名全量分流；本地测试不等于客户端实测。

### OI 训练：MAA OI Assistant 与旧工作目录

#### 2026-12-23

- 黑题 DP 与部分分: `P14637`, `P4383`, `P5896`, `P9171`, `性质分`
  - desc: NOIP 式规模与性质档、已做题排除和 Markdown 训练题面。
  - learnings: P9171 自拟性质档仅验证分数合计，算法收益未验证。
- 项目规则、调试与大文件: `AGENTS.md`, `[debug]`, `CKK`, `Output`, `git rm --cached`, `memory.rmp`
  - desc: 错误做法停止调试、码风、备份与文件放置；核对实际无感叹号项目路径。
  - learnings: 忽略规则不移除已跟踪文件；保留原路径要求路径仍可用。
- 训练续讲与具体题目: GCD 队列, QOJ7895, CF453E, CF438D, P11234, G123913, CF455D, P13270, P17833, P9531, P10787, P14347, P12445, P10441, P10197, P3721
  - desc: 均摊证明、整数溢出调试、实际提示及通过后归档。
  - learnings: 分清用户报告 AC 与实际评测；乘法须在计算前提升类型。
- 字符串练习及交互训练: AC 自动机, KMP, FHQ Treap, bitset, Knuth, 贡献法DP
  - desc: 字符串选题限制，以及拆分合并、互斥选择、区间贪心和贡献法教学记录。
  - learnings: 两次 bitset 原地更新可能非法同时选择；FHQ split 的边界和懒标记需逐步说明。
- 性能优化与题目溯源: P11994, Uiro, P18116, brave, 单调栈, stock.cpp, ZROI 2246
  - desc: 分段 ST、单 log 跳点、股票单调队列，实测和原题来源查找。
  - learnings: 区分本机基准与评测机估算；溯源需核对题意和样例，未确认不称原题。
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

- 肉鸽接管与小号常态加攻: Roguelike, ExitThenAbandon, maa-battle, 小号, 常态加攻, 波登可
  - desc: 已有探索的接管风险及按当前解锁练度筛选干员。
  - learnings: 查 Roguelike 配置；接管方案未实机验证。
- MAA 作业与一图流: `Mon3tr`, 重构体, `skill_usage`, PAT, `copilot-91823`, `SL-MO-1`
  - desc: 作业适配、治疗链、助战、最新练度刷新及验证边界。
  - learnings: 重构体尽早部署并分析血比治疗链；静态验证不等于实战通关。

### C:\Users\605\Documents\Codex\CHAT with GPT 与中文游戏音乐研究

#### 2026-12-23

- Minecraft 整合包与历史版本: Factory Age, ATM10, Slaughter Factory, RFTools, PE, Java, smooth lighting
  - desc: 刷怪肉汤方案、整合包差异和按实际特征匹配历史版本。
  - learnings: 核查整合包覆盖配方；模组存在不保证配方可制作。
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

- Codex 卡在正在思考: `logs_2.sqlite`, `responses_retry`, `429 Too Many Requests`
  - desc: 用只读日志按 thread、时间和级别定位自动重试。
  - learnings: 429 不足以确定具体配额或重置时间；活跃状态不等于正在生成。
- Codex 界面与工作流: `canOpenTextSideChat`, `moreDetailsEnabled`, Statsig, `4290238484`
  - desc: 选区侧边聊天、“更多详情”各自的可见性门控。
  - learnings: 旧 LevelDB 缓存不能证明当前账户开关状态。
- 睡眠计划: `SetSuspendState`, `SeShutdownPrivilege`, `NextRunTime`, `Codex-Sleep`
  - desc: Windows 一次性电脑睡眠、精确调度和验证。
  - learnings: 此机器曾报告 30 秒偏移；提前触发并有界等待；注册成功不等于实际睡眠已发生。
- Vitrite / MuMu: `RegisterHotKey`, `MuMuQtBridge`, UIPI, `virtrite 2`
  - desc: 热键、模拟器桥接崩溃及权限问题；含用户确认恢复的版本。
  - learnings: MuMu 12 用 Qt GUI 线程桥接；老板键恢复需避免闪屏，用户确认最终效果。
- 米哈游随机跳转: `aha.js`, `aha.wasm`, `location.replace`, `Mulberry32`
  - desc: 公网客户端跳转来源、候选集合、随机机制和触发条件。
  - learnings: 检查实时脚本及 WASM；浏览工具失败不等于站点不可用。
- 免疫交互练习: 免疫诊断, Graves, HIV, HLA, 抗原, 抗体
  - desc: 中文问答及尚未回答的抗原与抗体检测练习，cwd=MAA WHK Assistant。
  - learnings: 抗体阳性本身不证明当前感染；该次教学保持问答反馈节奏。
- 生物学与口服生物利用度: epinephrine, lysozyme, Mycoplasma, 抗生素
  - desc: 肾上腺素口服首过代谢，以及细菌细胞壁、溶菌酶和支原体。
  - learnings: 非肽类不等于口服有效；革兰氏阴性菌外膜降低部分药物接触但非绝对屏障。
