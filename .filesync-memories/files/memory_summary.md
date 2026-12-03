v1

## User Profile

- Works mainly in Chinese on advanced OI/C++ learning, contest materials, proofs, and debugging; also maintains Windows utilities and uses MAA/Arknights, Minecraft, and Codex desktop.
- Uses projects under `C:\Users\605\Documents\Codex`; values concrete deliverables and clear separation between local checks, user-reported AC, and live/online proof.
- Values own derivations and competitive C++ conventions: global arrays, 1-based entity indices, short names, and `init/solve/main` when supplied style supports it.

## User preferences

- For OI teaching, continue from the user's derivation in Chinese; give one advancing hint/question, wait, and honor “是或否”, “只找原题”, and “不要给思路” literally.
- In progressive algorithm study (“接下来做什么”“然后呢”), ask one key question, briefly correct it, then offer the next question; if asked “回答是或否”, answer only that.
- If proof detail is no longer useful (“不讨论这个证明了…”), pivot to reusable examples/classification rather than continuing the proof.
- For viable `[debug]`, preserve the supplied approach/style, make the smallest justified repair, identify concrete faults, and validate before reporting.
- “过了，总结记录吧” means update the review plus training record/archive, retaining “提示后 AC/完成” versus independent mastery.
- Before recommending training, search `outputs/训练记录.md`; avoid already solved or merely nominally black problems. Meaningful property subtasks and downloadable Markdown are expected when requested.
- For FlClash, use “扩展 → 脚本” and preserve all existing subscription configuration except the new group/rules.
- In live Windows debugging, inspect logs/dumps and test the shared affected path rather than accepting a restart workaround or a synthetic test as proof.
- Use connected Google Drive; do not treat retired local cloud-drive mounts as active paths. [ad-hoc note]
- When any local file path/name/type/content differs from the user's description, stop after read-only verification and report the mismatch.

## General Tips

- State validation limits exactly: static/local tests do not prove online AC, real egress, device behavior, or combat clears.
- Use authenticated browser DOM for sites blocked by direct access/Cloudflare.
- In multiple-choice bitset DP, shifts for alternatives must both use the old state; sequential updates accidentally allow taking both choices.
- For FHQ Treap rank split, check `k=s+1`: right recursion uses `k-s-1`, not `s-k`.
- For Windows memory pressure, compare RAMMap `Driver Locked` with MuMu `debugvm` allocation before calling it a leak; high handle counts alone do not rank RAM impact.
- For MAA work, recheck account, roster, theme/resources, assets, and unlocks; never mix main- and small-account facts or store secrets.
- For modular normalization, multiplying by `x^{-1}` needs `gcd(x,P)=1`; do not silently generalize to non-units.

## What's in Memory

### C:\Users\605\Documents\Codex\MAA OI Assistant

#### 2026-11-27

- Progressive contest-algorithm learning: `FHQ Treap`, `split(u,k)`, `k-s-1`, `bitset 多选择背包`, `2×2 翻转`, `贡献法 DP`
  - desc: Guided learning notes for interval-DP quadrangle inequality, implicit Treap, bitset choices, interval greedy/DSU, parity construction, and contribution DP.
  - learnings: Use old `f` for both bitset choices; rank split uses `k-s-1`; contribution DP computes current value before inserting it.

#### 2026-11-26

- Two sequences range chmax and good-subarray search: `c_i=max(2a_i+1,2b_i)`, `range-chmax`, `P9631`, `CF1567E`
  - desc: Original/similar-problem search and difficulty estimate for queries counting contiguous ranges with `a_i>=b_i` after independent range chmax operations.
  - learnings: One-sequence odd/even encoding is the key reduction; no exact original was found.

#### 2026-11-23

- High-difficulty DP selection and P9171 sheet: `P9171`, `染色数组`, `NOI+/CTS`, `outputs/P9171-染色数组-训练题面.md`
  - desc: Unsolved hard-DP selection, 100-point Markdown sheet, and verification boundary for self-designed subtasks.
  - learnings: Check training records first; only `n=2m` had stated O(m^2) support.

- Greedy majority modular proof and OI debugging/training: `众数`, `gcd`, `x^{-1}`, `P3721`, `P10197`, `训练记录`
  - desc: Incomplete proof conditions plus minimal C++ repairs, differential validation, and archive conventions.
  - learnings: Normalization needs a unit case split; preserve source-style/status evidence.

### C:\Users\605\Documents\Codex\2026-10-22\new-chat

#### 2026-11-26

- NetEase tie order and Arknights Garrison/Matrix: `popularity=100`, `order=hot`, `精准`, `奥术`, `不屈`, `回顾焦点`
  - desc: Server ordering for capped NetEase heat; current 卫戍协议 build roles; Matrix historical-replay UI needs in-game confirmation.
  - learnings: Preserve `order=hot`, not comment-count sorting.

### Windows desktop / C:\Users\605\Documents\Codex\2026-10-29\mumu

#### 2026-11-25

- virtrite 2 MuMu bridge and hotkey repair: `MuMuQtBridge.dll+0x96EC`, `TlsAlloc`, `RegisterHotKey`, `WM_HOTKEY`, `22/22`
  - desc: Crash and post-wake/global-shortcut repair for virtrite 2; also routes Vitrite/Milthm/Endfield diagnosis.
  - learnings: Replace emulated TLS guard; use Qt opacity bridge for MuMu; registered hotkeys were user-confirmed.

### Older Memory Topics

#### C:\Users\605\Documents\Codex\MAA OI Assistant*

- Contest collaboration and artifacts: `P12445`, `P10197`, `P11994`, `P14347`, `P17834`, `std.cpp`, `solution.md`, `partial.cpp`
  - desc: OI workflow, source-style debugging, training records, contest-material delivery, and special-judge defaults.

- Guided teaching, DP, and proof qualification: `QOJ24893`, `P9531`, `2D prefix sum`, `tree-dp`, `rerooting`
  - desc: One-step teaching boundaries, DP derivations, and explicit validation/proof limits in the MAA OI Assistant checkouts.

#### C:\Users\605\Documents\Codex\MAA Arknights Assistant

- Copilot, roster, and roguelike: `prts://96155`, `Mon3tr S1`, `Roguelike@Continue`, `ExitThenAbandon`, `small-account`
  - desc: Static Copilot adaptation, account-separated roster screening, and untested existing-exploration takeover behavior.

#### Windows / CHAT with GPT

- Utilities and research: `Vitrite`, `UIPI`, `WS_EX_LAYERED`, `FlClash`, `BOF22`, `NetEase`
  - desc: Transparency diagnosis, subscription-script override, and time-sensitive music/game research; recheck live state first.

- Mobile games and music research: `Arcaea`, `World Extend`, `Memory Archive`, `BOF22`, `NetEase`, `Arknights terrain`
  - desc: Date/server-sensitive acquisition, ranking, terrain, Garrison Protocol, and Matrix-history answers; verify current conditions.

#### Codex desktop / FileSync

- Product UI, local instructions, and sync hygiene: `canOpenTextSideChat`, `Statsig`, `FileSync`, `scan.json`, `Google Drive`
  - desc: Separate product modes from remote gates; use Drive, not the retired mounted cloud path. [ad-hoc note]

#### Minecraft / PCL

- Repair and gameplay research: `Fabric`, `26.3`, `Pocket Edition 0.15.0`, `emerald farms`
  - desc: Version-sensitive launcher repair and gameplay research; use current sources and server/version context.
