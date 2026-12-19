v1

## User Profile

- Works mainly in Chinese on advanced OI/C++ learning, contest debugging, proofs, and training materials; also uses Codex projects for MAA/Arknights, Minecraft/modpacks, Windows utilities, FileSync, and high-school chemistry/biology practice.
- Values concrete, evidence-bounded deliverables: distinguish local/static checks, user-reported AC, and live/online/device proof.
- Uses a competitive C++ style with global arrays, short names, `init/solve/main`, and 1-based entity indices when the actual code supports it.

## User preferences

- For OI tutoring, continue from the user’s derivation in Chinese; give one advancing question/hint, wait, and honor “是或否”, “只找原题”, and “不要给思路” literally.
- In incremental learning and chemistry practice, use one short calculation/judgement at a time with immediate correction; do not declare mastery while the final answer remains unverified.
- In biology tutoring, let the user answer first, then correct and add the likely misconception; distinguish the high-school exam conclusion from conditional research-level exceptions when they probe a concept boundary.
- For viable `[debug]`, preserve the supplied approach/style, make the smallest justified repair, identify concrete faults, and validate it before reporting.
- “过了，总结记录吧” means record review/training status while preserving “提示后 AC/完成” versus independent mastery.
- For performance questions, test the supplied contest code on specified data and report wall/CPU time, environment, and bounded estimates; do not substitute a rewrite or infer judge acceptance from local timing.
- When repeated resends do not resolve a stuck Codex chat, inspect thread state and local logs for a specific cause instead of repeating generic restart/network advice.
- For modpack automation, provide a concrete machine chain (inputs, outputs, connections, power/material requirements), not just mod names.
- For GTL machine-material questions, “后面不需要告诉我工作台和多方块摆放方式”: give block counts, raw-material totals, staged crafting, and savings; omit crafting-grid and structure-layer diagrams.
- When asking “有什么是不能口服的吗”, give a named counterexample and mechanism rather than only an abstract hormone classification.
- Do not treat retired local cloud-drive mounts as current defaults; use connected Google Drive or a current-request path. [ad-hoc note]

## General Tips

- State validation limits exactly: static/local tests do not prove online AC, real egress, device behavior, combat clears, in-game production, or unknown platform algorithms.
- For current game/platform questions, separate local-JAR/source/manifest evidence from live testing; failed 403/404 web requests are not validation.
- For FileSync, active Codex online mode is one-way Push; forced `git add -A -f` requires explicit tool-level exclusions, not only `.gitignore`.
- For a long-running Codex `inProgress` turn, use `read_thread`/`wait_threads(timeoutMs:0)` and read-only `logs_2.sqlite` thread logs; a 429 plus `responses_retry` means backoff, not model thinking.

## What's in Memory

### C:\Users\605\Documents\Codex\MAA WHK Assistant

#### 2026-12-17

- Interactive high-school biology immunology tutoring: `免疫调节`, `三道防线`, `记忆B细胞`, `第二信号`, `二次免疫`, `细胞内病毒`
  - desc: Question-answer-correction teaching of immune organs, defense lines, humoral immunity, and the limits of the memory-B-cell “second signal” simplification.
  - learnings: The cellular-immunity explanation was introduced; teach “二次免疫更快、更强” without claiming memory B cells universally need only a first signal.

#### 2026-12-16

- Hormone oral-availability counterexample: `肾上腺素`, `epinephrine`, `oral administration`, `first-pass metabolism`, `MAO`, `COMT`, `FDA`, `SmPC`
  - desc: FDA/SmPC-backed explanation that ordinary oral epinephrine is ineffective despite having no peptide bond; use for biology/pharmacology counterexamples.
  - learnings: Test digestive stability, absorption, and presystemic metabolism separately; say “not ordinarily orally effective,” not that every oral-related route fails.

#### 2026-12-10

- Ksp and selective precipitation tutoring: `Ksp`, `Qsp`, `CaF2`, `AgCl`, `common-ion effect`, `M(OH)2`
  - desc: One-step Chinese tutoring for solubility products, precipitation decisions, and pH windows.
  - learnings: Compare `Qsp` with `Ksp`; include a complete-precipitation lower endpoint but exclude an unwanted ion’s start-precipitation endpoint. Resume the unanswered hydroxide-pH calculation.

### C:\Users\605\Documents\Codex\CHAT with GPT

#### 2026-12-17

- GTL 1.4.5.0 steam machines and boiler water: `GTL`, `GTCEu`, `steam-foundry`, `steam-piston-hammer`, `large-steam-centrifuge`, `primitive-pump`, `steamPerWater`, `ftbquests`, `KubeJS`
  - desc: Local pack-evidence planning for bronze gearboxes, steam interfaces, steam multiblocks, and sustained boiler water supply.
  - learnings: Verify names/recipes with language files, KubeJS, and quests before decompiled fields; full bronze boiler is about 800 mB/s, while pump figures vary by biome/output hatch/rain/throttle.

#### 2026-12-09

- Factory Age versus ATM10 automation: `Slaughter Factory`, `Mechanical Dirt`, `RFTools Spawner`, `Matter Beamer`, `Apothic Spawners`, `Hostile Neural Networks`
  - desc: Pack-specific meat production, selected-mob spawning, and resource-route comparison; use when the user wants an actionable setup.
  - learnings: Factory Age has RFTools Utility rather than Apothic Spawners; ATM10 adds several spawning/resource systems. Source-derived loops need in-game verification.

### Older Memory Topics

#### C:\Users\605\Documents\Codex\MAA OI Assistant

- Contest debugging, teaching, and training selection: `P3721`, `P10197`, `P9171`, `QOJ24893`, `range-chmax`, `股票`
  - desc: Evidence-bounded C++ debugging, proof continuation, original-problem search, and hard-DP training materials; open `MEMORY.md` for exact invariants and status.
- P18116 benchmark and progressive algorithms: `P18116`, `full.in`, `i7-8700K`, `FHQ Treap`, `bitset 多选择背包`, `贡献法 DP`
  - desc: Use for measured contest-code performance and question-led algorithm study; cwd=C:\Users\605\Documents\Codex\MAA OI Assistant.

#### C:\Users\605\Documents\Codex\2026-11-04\cong

- FileSync online sync and `.rmp` exclusion: `sync.ps1`, `NonInteractive`, `codexRunning`, `Get-DocumentsExclusions`, `git add -A -f`, `ExclusionRegression=PASS`
  - desc: One-way online-backup scope and a regression-tested local `.rmp` exclusion; cwd=C:\Users\605\Documents\Codex\2026-11-04\cong.

#### C:\Users\605\Documents\Codex\MAA Arknights Assistant

- Copilot, roster, and roguelike: `prts://96155`, `Mon3tr S1`, `Roguelike@Continue`, `ExitThenAbandon`, `small-account`
  - desc: Account-specific MAA adaptation and source-derived continuation risks; recheck live data.

#### Windows / Codex desktop / web-game research

- Diagnostics and time-sensitive research: `429 Too Many Requests`, `logs_2.sqlite`, `PcaSvc`, `MuMu`, `FlClash`, `NetEase`, `Arcaea`
  - desc: Windows/Codex diagnosis, configuration preservation, and current-game/platform research; verify time-sensitive facts.
