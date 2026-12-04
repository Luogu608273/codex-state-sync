v1

## User Profile

- Works mainly in Chinese on advanced OI/C++ learning, contest debugging, proofs, and training materials; also uses Codex projects for MAA/Arknights, Minecraft/PCL, Windows utilities, and high-school chemistry practice.
- Values concrete, evidence-bounded deliverables: distinguish local/static checks, user-reported AC, and live/online/device proof.
- Has a recognizable competitive C++ style: global arrays, short names, `init/solve/main`, tab indentation, and 1-based entity indices when their actual code supports it.

## User preferences

- For OI tutoring, continue from the user’s derivation in Chinese; give one advancing question/hint, wait, and honor “是或否”, “只找原题”, and “不要给思路” literally.
- In incremental learning (“接下来做什么”“然后呢”) and chemistry practice, use one short question at a time with immediate correction; check arithmetic and significant figures when challenged.
- For viable `[debug]`, preserve the supplied approach/style, make the smallest justified repair, identify concrete faults, and validate it before reporting.
- “过了，总结记录吧” means record the review/training status while preserving “提示后 AC/完成” versus independent mastery.
- For performance questions, test the supplied contest code on the specified data and report wall/CPU time, machine/compiler, I/O, and platform-bounded estimates; do not substitute a rewrite or infer judge acceptance from local timing.
- When repeated resends do not resolve a stuck Codex chat, inspect thread state and local logs for a specific cause rather than repeating generic restart/network advice.
- Use command-line repair when requested and do not launch software after “不用启动”.
- Do not treat retired local cloud-drive mounts as current defaults; use connected Google Drive or a path supplied in the current request. [ad-hoc note]

## General Tips

- State validation limits exactly: static/local tests do not prove online AC, real egress, device behavior, combat clears, or unknown platform algorithms.
- Use authenticated browser DOM for pages blocked by direct access/Cloudflare.
- For MAA work, recheck account/roster/theme/resources and keep main- and small-account facts separate; never store secrets.
- For current game/platform questions, distinguish returned ordering from exposed rounded fields and give conditional mechanics calculations as formulas when trigger counts/geometry are unknown.
- When PCL/Fabric seems installed but launches vanilla, inspect the root version JSON, effective `mainClass`, install manifest, and cache; legacy Forge Java fixes should be per instance.
- For a long-running Codex `inProgress` turn, use `read_thread`/`wait_threads(timeoutMs:0)` and the read-only `logs_2.sqlite` thread logs; a 429 plus `responses_retry` means backoff, not model thinking. Do not keep resending once confirmed.

## What's in Memory

### C:\Users\605\Documents\Codex\MAA OI Assistant

#### 2026-12-03

- P18116 contest-code full-data benchmark: `P18116`, `contest.cpp`, `full.in`, `600000 matches`, `st1`, `st2`, `i7-8700K`
  - desc: User-supplied contest code measured three times on `N=Q=600000`; includes a bounded CCF/NOI Linux i7-8700K estimate.
  - learnings: Median local wall time was 1.594 s; the ~1.6 s contest code is not the prior ~3.3 s rewrite, and 1.4–1.8 s remains an estimate rather than judge proof.

#### 2026-11-27

- Progressive contest-algorithm learning: `FHQ Treap`, `split(u,k)`, `bitset 多选择背包`, `2×2 翻转`, `贡献法 DP`
  - desc: Interactive Chinese teaching patterns and reusable algorithm facts.
  - learnings: Preserve user notation and advance one proof/code observation at a time.

### C:\Users\605\Documents\Codex\2026-12-02\s

#### 2026-12-02

- Codex thread stuck in “正在思考”: `429 Too Many Requests`, `responses_retry`, `logs_2.sqlite`, `read_thread`, `wait_threads`, `inProgress`
  - desc: Windows Codex diagnosis for a thread whose displayed thinking state was service retry backoff; use before advising another resend.
  - learnings: Filter the local SQLite `logs` table by `thread_id` and WARN/ERROR; bare 429 evidence does not identify the exact plan/account limit.

### C:\Users\605\Documents\Codex\MAA WHK Assistant

#### 2026-12-02

- Acid-base titration guided practice: `酸碱滴定`, `0.08000 mol/L`, `酚酞`, `半计量点`, `pH≈pKa`
  - desc: One-step Chinese tutoring for reading/error/indicator/hydrolysis questions; resume the unanswered half-equivalence derivation.
  - learnings: Separate pH-7 equivalence cases from actual indicator endpoints; preserve significant zeros.

### C:\Users\605\Documents\Codex\2026-10-22\new-chat

#### 2026-12-02

- NetEase hot order and Morpheus damage: `popularity=100`, `order=hot`, `莫菲丝`, `梦醒`, `D2`, `D3`
  - desc: Search here for server ordering limits or conditional S2/S3 per-target versus aggregate damage.
  - learnings: Comments do not reconstruct returned order; list mechanism terms/trigger assumptions before a total-damage claim.

### C:\Users\605\Documents\Codex\CHAT with GPT / PCL

#### 2026-11-30

- Minecraft Fabric and Java diagnosis: `26.3.json`, `KnotClient`, `InstanceCache`, `Java 17`, `major version 69`
  - desc: PCL root-profile repair, mod side requirements, diamond-item constraints, and per-instance Java mismatch fix.
  - learnings: A nested Fabric profile is not enough; inspect the actual selected root configuration and log runtime.

### Older Memory Topics

#### C:\Users\605\Documents\Codex\MAA OI Assistant

- Contest collaboration, optimization, and reviews: `P3721`, `P10197`, `P11994`, `P14347`, `P17834`, `range-chmax`, `股票`
  - desc: Debugging, source lookup, DP/proof boundaries, and verified C++ optimization; open `MEMORY.md` for exact invariants and test plans.
- Teaching, task selection, and proof continuation: `QOJ24893`, `P9531`, `P9171`, `tree-dp`, `rerooting`, `2D prefix sum`
  - desc: Contest-status-safe teaching, hard-DP selection, and partial proof work; preserve incompleteness rather than inventing a finished algorithm.

#### C:\Users\605\Documents\Codex\MAA Arknights Assistant

- Copilot, roster, and roguelike: `prts://96155`, `Mon3tr S1`, `Roguelike@Continue`, `ExitThenAbandon`, `small-account`
  - desc: Account-specific MAA adaptation and source-derived continuation risks; recheck live data.

#### Web/game research

- Arcaea, BOF22, and game-history questions: `Arcaea`, `World Extend`, `BOF22`, `NetEase`, `Pocket Edition 0.15.0`, `emerald farms`
  - desc: Date-sensitive acquisition/ranking/genre and Minecraft historical/farming research; verify current conditions and metric definitions.

#### Windows / Codex desktop / Minecraft

- System and workflow diagnostics: `PcaSvc`, `RAMMap`, `MuMu`, `FlClash`, `FileSync`, `canOpenTextSideChat`, `Statsig`
  - desc: Windows memory/opacity tools, configuration preservation, and Codex/FileSync/side-chat investigation.
