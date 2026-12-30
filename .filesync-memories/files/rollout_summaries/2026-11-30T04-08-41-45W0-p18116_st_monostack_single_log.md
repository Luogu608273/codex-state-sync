thread_id: 01a22aa4-0146-7c73-ba86-992546846a00
updated_at: 2026-12-23T08:28:24+00:00
rollout_path: C:\Users\605\.codex\sessions\2026\11\30\rollout-2026-11-30T12-08-58-01a22aa4-0146-7c73-ba86-992546846a00_01a22aa4-43cf-7b60-8f0b-e2b4e5414ed0.jsonl
cwd: \\?\C:\Users\605\Documents\Codex\MAA OI Assistant
git_branch: main

# P18116 勇者：ST 表二分、性能对比与单 log 单调栈改写

Rollout context: 项目 `C:\Users\605\Documents\Codex\MAA OI Assistant`，PowerShell，TDM-GCC 10.3.0，i5-12500。用户进行信息学竞赛训练，要求中文、竞赛 C++，实际读取码风参考，验证正确性与性能。

## Task 1: P18116 ST 表 + 二分实现及测试

Outcome: success

Preference signals:
- 用户明确要求“用 st 表 + 二分”，并“造一个满数据测一下时间，另外测一下大样例” -> 按指定方法实现，同时实际编译运行、核对答案和计时。
- 用户要求“参照我的码风重写”，随后给出 `C:\Users\605\我的云端硬盘\CKK` -> 优先读取该本地同步目录的代表性源码，不凭空模仿。
- 用户明确说“st 表要开成 st1 st2”，继而“query 不要传 st 数组” -> 对这种性能敏感的双表代码用独立全局数组和各自直接访问的查询函数。

Key steps:
- 查阅洛谷题面和 `AGENTS.md`；读取 CKK 中 `P11994.cpp`、`2267F2.cpp` 等真实源码。
- `outputs/P18116/brave.cpp` 使用前缀和 `s`、`st1` 存 `a[i]-s[i-1]`、`st2` 存 `a[i]+s[i]`，RMQ 判定可连续击败的最远位置。
- 10 组大样例、54,000 次随机询问逐次模拟对拍、满数据答案均匹配。满数据生成脚本 `C:\Users\605\Documents\Output\P18116\bench.py`。

Failures and how to do differently:
- 初版在本机 brave10 约 3.3 s，用户指出赛场 900 ms。拆表与去掉数组参数没有带来显著实测加速；反汇编显示 `-O2` 已内联。快读约省 0.7 s，但不是主要差距。
- 初版每次折返对整侧剩余区间二分；不能仅根据平台差异解释性能。应先比较实际算法操作次数。

## Task 2: 分析赛时代码为何更快

Outcome: success

Preference signals:
- 用户贴出完整赛时代码让“你看看” -> 使用原样代码复测，不擅自重写。

Key steps:
- 保存用户源码为 `C:\Users\605\Documents\Output\P18116\contest.cpp`，同编译器同参数 `-std=c++17 -O2` 交错计时。
- `brave10` 用户版中位数 1.388 s，旧版 3.146 s；满数据 1.609 s 对 4.292 s。用户版通过 L/R 维护已清除区间，避免每段直接从当前位置处理整侧的方式与旧版有差异。
- 插桩测得 brave10 用户版 226,906,394 次二分，旧版 235,714,568 次；满数据用户版 465,200,000 次，说明不能用二分次数单独解释耗时差距。

Reusable knowledge: 诊断脚本在 Output/P18116 下，`compare_contest.py`、`diagnose.py`、`verify_latest.py`；Windows 可用 GetProcessTimes 区分 CPU 与墙钟，交错多轮取中位数。

## Task 3: 单独复测满数据

Outcome: success

Preference signals:
- 用户说“不用比较了，再测测满数据” -> 立即收窄任务，仅跑指定版本与满数据，不继续额外比较。

Key steps:
- 用户赛时代码满数据三次墙钟 1.594、1.576、1.596 s，中位数 1.594 s，CPU 中位数 1.562 s，600000 个答案每次匹配。

## Task 4: 估算 CCF i7-8700K 评测时间

Outcome: uncertain

Preference signals:
- 用户明确要求“推测评测机上的时间” -> 基于本机实测与目标单核性能给估计范围，明确不是目标机实测。

Key steps:
- 本机 i5-12500 完整程序 CPU 中位数 1.812 s；仅输入输出的替代程序 0.719 s。助手用 Geekbench 单核 1913 / 1590 粗略估算 i7-8700K 为约 1.6 s，范围 1.4–1.8 s。

Failures and how to do differently:
- WSL 未安装，未获得 Linux 或 8700K 实测。读写替代程序也改变了执行路径，因此相减和跨平台换算仅粗估；不要把估值当成评测结果。

## Task 5: 按单调栈跳点改成单 log

Outcome: success

Preference signals:
- 用户指定“把这个代码改成单 log，思路是单调栈预处理对于每个位置最大的满足 … 的点 r_i，l_i 同理” -> 保留用户赛时代码结构，按指定单调栈跳点优化，不另起炉灶。

Key steps:
- 新建 `outputs/P18116/brave_single.cpp`。实际实现的右跳 `nxt[i]` 为右侧第一个 `a[j]-sum[j-1] > a[i]-sum[i-1]` 的位置，左跳 `pre[i]` 为左侧第一个 `a[j]+sum[j] > a[i]+sum[i]` 的位置；注意用户原话“最大”与实现的最近严格更大需区分。
- 通过跳点批量计算区间增益，时间截断时二分；跳点攻击力至少翻倍，按方向的链跳次数可用 O(log A) 论证，另有起点定位及截断 O(log n)。
- 10 组样例、54,000 次随机询问、600000 满数据答案匹配。本机 brave10 中位数 0.828 s，满数据 0.763 s。

References:
- `outputs/P18116/brave_single.cpp`、`outputs/P18116/brave.cpp`
- `C:\Users\605\Documents\Output\P18116\contest.cpp`、`full.in`、`full.ans`、`random.in`、`random.ans`
- `C:\Users\605\Downloads\brave\brave1.in` 至 `brave10.in` 及对应 `.ans`
- `C:\TDM-GCC-64\bin\g++.exe`，编译参数 `-std=c++17 -O2 -Wall -Wextra`
