thread_id: 01a0f184-ab47-7b92-81fe-2d65c1d6977f
updated_at: 2026-12-23T08:28:24+00:00
rollout_path: C:\Users\605\.codex\sessions\2026\10\21\rollout-2026-10-21T12-18-53-01a0f184-ab47-7b92-81fe-2d65c1d6977f_01a15cae-f9b6-72a1-b647-fadb21eb1e7e.jsonl.zst
cwd: C:\Users\605\Documents\Codex\MAA OI Assistant!
git_branch: main

# OI project rules, file placement, Git exclusions, and training-record lookup

Rollout context: Windows/PowerShell; primary workspace reported as `C:\Users\605\Documents\Codex\MAA OI Assistant!`. However, later filesystem inspection found the actual rules and training records under `MAA OI Assistant` (without `!`); the similarly named directory with `!` contained only `work` at inspection time. Verify actual paths rather than trusting workspace metadata. The rollout spans several user requests from October 21 through November 23, 2026.

## Task 1: Persist complete-code requirement for debugging

Outcome: success

Preference signals:
- User: `[debug]时还要给出完整代码。写入。` → For ordinary debugging, explain errors and modifications and provide the complete corrected code, preserving the original approach and minimizing changes.

Key steps:
- Read project `AGENTS.md`; inserted the rule next to the existing minimum-change debugging instruction.
- Backed up the original and verified the written line with `rg` and readback.

Reusable knowledge:
- Later user instruction supersedes the complete-code requirement when the algorithmic approach itself is incorrect; see Task 4.

References:
- `AGENTS.md`: `[debug] 时，在说明错误和修改点后，还要给出修改后的完整代码；仍遵守最小幅度修改、不更改思路的要求。`
- Backup: `outputs/规则修改备份/2026-10-21-debug-full-code-0e7a4fac/AGENTS.md.bak` in the then-used `!` directory.

## Task 2: Persist personal coding style and Google Drive code location

Outcome: success

Preference signals:
- User: `编写代码时学习我的码风，这个也写进去` → Learn actual user code style, including names, layout, templates, data structures and implementation habits; do not gratuitously modernize existing code.
- User: `我的代码文件夹在 云端硬盘/CKK，这个不知道有没有，也写进去` → Record the Drive folder and read representative actual code when needed.

Key steps:
- Updated project `AGENTS.md` style rule and added the Drive location.
- Initial write verification failed (`写入校验失败。`) after newline-dependent replacement; a subsequent regex-based insertion succeeded and `rg` confirmed both rules.

Failures and how to do differently:
- Avoid assuming CRLF around headings; detect the file's line endings or match headings with `(?m)^...\r?$`.
- Do not treat `云端硬盘/CKK` as a local path. Existing memory explicitly warned that `H:\我的云端硬盘` is retired; use connected Google Drive search/list/read tools if available. No Drive code was actually read in this task.

References:
- Project rule: `编写代码时主动学习并沿用用户实际提供或读取到的代码风格`.
- Backup: `outputs/规则修改备份/2026-10-23-style-ckk-1ca22511/AGENTS.md.bak`.

## Task 3: Persist Git-aware backup policy globally

Outcome: success

Preference signals:
- User: `我已经接入了 git，只要是在 gitignore 以外的文件应该都不用备份。这个写入全局` → Avoid extra backups for non-ignored files in Git-managed projects; ignored or non-repository files require case-specific judgment.

Key steps:
- Read `C:\Users\605\.codex\AGENTS.md`, checked its attributes/link information, preserved existing text and encoding, appended the rule and verified with `rg`.

Reusable knowledge:
- Global instructions are at `C:\Users\605\.codex\AGENTS.md`; directory/project rules are separate. Earlier memory warned against force-overwriting a reparse point or losing existing instructions; in this instance `Get-Item` reported `Archive` without link information.

References:
- Global section `文件修改与备份`.
- Rule: `在已接入 Git 的项目中，修改未被 .gitignore 忽略的文件时，默认不额外创建备份文件；被忽略或位于 Git 仓库之外的文件，按实际需要决定是否备份。`

## Task 4: Stop debugging when the approach is incorrect

Outcome: success

Preference signals:
- User: `如果在调试代码时发现做法不正确，报告做法不正确，然后停止调试` → Once the approach is confirmed wrong, explicitly report that and its reason/counterexample, then stop; do not switch approaches or provide a corrected full implementation unless asked.

Key steps:
- Initial read of `MAA OI Assistant!\AGENTS.md` failed because it did not exist.
- Located actual `C:\Users\605\Documents\Codex\MAA OI Assistant\AGENTS.md` via `rg --files --hidden -g AGENTS.md -g '!**/.git/**'`; read directory and project rules, then inserted rule and verified at line 16.

Failures and how to do differently:
- Workspace metadata with `!` was stale/inconsistent with actual files. Do not silently assume similarly named directories are interchangeable; inspect paths and report the target.
- The stop rule explicitly takes priority over the earlier full-code instruction and the broad constant-optimization exception.

References:
- `调试代码时，一旦确认做法不正确，应明确报告“做法不正确”，指出具体错误原因或反例，然后立即停止调试；不继续修改代码，不更换做法，也不提供完整修正版，等待用户下一步要求。`
- `git -C 'C:\Users\605\Documents\Codex' diff --numstat -- 'MAA OI Assistant/AGENTS.md'` returned `2 0`.

## Task 5: Move existing .in/.exe files and set global output location

Outcome: success

Preference signals:
- User: `.in 和 .exe 不要放到 Codex 文件夹里面，放到 文档/Output` → Place these artifacts outside Codex, under Documents/Output, including future compiler and test artifacts.
- User: `然后你检查当前里面有没有，如果有也丢到那里` → Inspect existing files and migrate them, not just write a rule.

Key steps:
- Scanned `C:\Users\605\Documents\Codex` recursively with a queue, avoiding reparse points. Found 303 files: 204 `.in`, 99 `.exe`, totaling 317,665,659 bytes.
- Preserved relative paths beneath `C:\Users\605\Documents\Output\Codex`, checked destination collisions and parent paths, hashed before/after moving, and wrote a CSV manifest. All 303 verified, zero failures, zero remaining matching files on rescan.
- Added global rule to `.codex/AGENTS.md`.

Failures and how to do differently:
- Initial scan failed on a vanished directory `MAA Arknights Assistant!\data\maa-probe-2026-10-10`. Second scan checked directory existence before enumeration. Avoid assuming a filesystem snapshot remains stable.
- Scripts/shortcuts referencing old paths may need updates; they were not automatically updated.

References:
- Manifest: `C:\Users\605\Documents\Output\文件迁移清单-2026-10-29-399d3501.csv`.
- Verification: `REMAINING=0`, `MANIFEST_ENTRIES=303`, `INVALID_DESTINATIONS=0`.

## Task 6: Locate training record list

Outcome: success

Preference signals:
- User asked `我在那里可以查看做题记录的清单` → Give a direct clickable file link and absolute path rather than generic navigation.

Key steps:
- After default working-directory process creation failed with `目录名称无效。 (os error 267)`, retried with explicit valid workdir `C:\Users\605\Documents\Codex`.
- Located and read the header of `MAA OI Assistant/outputs/训练记录.md`; also found `outputs/训练档案.md` and `outputs/复盘/`.

References:
- `C:\Users\605\Documents\Codex\MAA OI Assistant\outputs\训练记录.md`
- Record columns include date, problem, result, time, completion mode, sticking points, review location and redo status.

## Task 7: Persist global large-file placement rule

Outcome: success

Preference signals:
- User: `过大的文件不要放入 /Codex，放入 /Output，写入全局` → Keep large files outside Codex, under Documents/Output; use project/task subdirectories as needed.

Key steps:
- Appended the global rule to `.codex/AGENTS.md`, preserving newline/UTF-8 BOM handling; verified with `rg`.

References:
- Global line 15: `过大的文件统一放在 C:/Users/605/Documents/Output，可按项目和任务建立子目录；不要在 C:/Users/605/Documents/Codex 及其子目录中创建或存放。`

## Task 8: Migrate memory.rmp while preserving original path

Outcome: fail

Preference signals:
- User requested migration of `C:\Users\605\Documents\Codex\2026-11-13\d-2\work\memory-20261121` and `保留原路径` → Preserve usability of original path, not merely the destination's relative hierarchy.

Key steps:
- Inspected directory: `memory.rmp` 217,797,719 bytes, `capture-rammap.ps1` 890 bytes, `capture-result.json` 50 bytes.
- Attempted file symbolic link after moving `memory.rmp`; creation failed with `Administrator privilege required for this operation.` Rollback moved file back.
- Attempted a directory-junction migration; command was rejected with `blocked by policy` before execution. Rechecked original file and confirmed it was an ordinary file at original location.

Failures and how to do differently:
- No successful migration occurred. Do not claim the link or migration exists. Check privilege and link feasibility before moving; preserve rollback. Respect policy denials rather than attempting to circumvent them.
- User later explicitly allowed a migration note if migration cannot be implemented; see Task 9.

References:
- Planned target: `C:\Users\605\Documents\Output\Codex\2026-11-13\d-2\work\memory-20261121\memory.rmp`.
- Errors: `Administrator privilege required for this operation.`; `blocked by policy`.

## Task 9: Prevent large files from entering Git and document failed migration

Outcome: success

Preference signals:
- User: `我需要保证 .git 提交的时候不会提交这些大文件` → Protect against ordinary Git staging, not just file placement.
- User: `如果实现不了的话你就在那个位置留下迁移说明什么的` → If original-path migration fails, leave an explanatory note in the original directory.

Key steps:
- Scanned files >=50 MiB, excluding `.git` and reparse points. Found `memory.rmp` (217,797,719 bytes) and `2026-11-05/b-n/work/scan.json` (103,357,739 bytes).
- Added case-insensitive `.rmp` ignore pattern and exact path for `scan.json` to root `.gitignore`.
- `git ls-files` showed `scan.json` tracked; ran `git rm --cached -- 2026-11-05/b-n/work/scan.json`, leaving local file intact. `memory.rmp` was not tracked.
- Wrote `迁移说明.md` alongside `memory.rmp` explaining original location, planned destination, failed link attempts and Git exclusion.
- `git check-ignore -v` confirmed both rules; `git ls-files --stage` returned no entries for the two paths. No commit was created.

Failures and how to do differently:
- `.gitignore` alone does not untrack an already tracked file. Check the index and use `git rm --cached` only when appropriate.
- Existing historical commits still contain `scan.json`; this work did not rewrite history. `git add -f` can bypass ignores. Tool evidence showed `check-ignore`, not an actual ordinary `git add` test.

References:
- `.gitignore`: `*.[rR][mM][pP]` and `/2026-11-05/b-n/work/scan.json`.
- Note: `2026-11-13/d-2/work/memory-20261121/迁移说明.md`.
- Verification output: `rm '2026-11-05/b-n/work/scan.json'`; `git check-ignore -v` matched both paths.
