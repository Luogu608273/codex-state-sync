thread_id: 01a1d2ae-df3f-75e3-9eca-aa7f685deb5c
updated_at: 2026-12-28T08:57:32+00:00
rollout_path: \\?\C:\Users\605\.codex\sessions\2026\11\13\rollout-2026-11-13T10-13-58-01a1d2ae-df3f-75e3-9eca-aa7f685deb5c.jsonl
cwd: \\?\C:\Users\605\Documents\Codex\2026-11-13\d-2
git_branch: main

# Windows memory troubleshooting identified recurring service handle accumulation and separate MuMu memory allocations.

Rollout context: Chinese-language troubleshooting on Windows 10 Enterprise G, build 19044, approximately 16 GiB RAM. The user repeatedly requested live diagnosis of high memory usage. PowerShell/CIM, Python ctypes, Sysinternals RAMMap and MuMu's management CLI were used. The normal shell was not elevated; administrative changes were executed through a separate elevated PowerShell helper and verified via JSON results and independent CIM queries.

## Task 1: Diagnose extreme memory usage (Nov 13)
Outcome: partial

Key steps: Collected physical availability, commit, pools, uptime and grouped process private working sets. Found 861–394 MiB available out of 16,104 MiB. Native handle enumeration identified PcaSvc host PID 10224 holding 51,842 distinct process objects while only 287 processes were running. System process-object counter was approximately 52,000. The assistant recommended an administrator PowerShell restart with before/after snapshots; no restart was performed or verified in this turn. User reported '进行过注销但是没有效果' (signing out did not help), making system-service object retention particularly relevant. Microsoft documents that terminated process objects persist while other handles remain open. The actual total memory attributable to this service remained unmeasured at this point.

## Task 2: Diagnose recurrent memory spike and high svchost handle counts (Nov 18)
Outcome: success

Key steps: Mapped top handle-count svchost instances to services using Win32_Service.ProcessId. PcaSvc PID 10352 held 11,978 distinct process handles; another host belonged to WpnUserService_bede8 and mostly held registry keys/events. Restarted PcaSvc through elevated helper. Before/after JSON verified process objects 12,219→377, service-host handles 12,291→182 and available memory 884→2,064 MiB. Short monitoring showed PcaSvc handles stable near 183; notification service remained near 13,200. This established substantial impact from PcaSvc on that occasion, but did not establish notification service as the same leak.

## Task 3: Disable PcaSvc on explicit user choice
Outcome: success

Preference signals: User selected '停用 PcaSvc，避免继续堆积' after being told disabling it removes automatic legacy compatibility detection and repair prompts. This was explicit authorization for persistent disabling, not merely a restart.

Key steps: Elevated helper ran Set-Service -Name PcaSvc -StartupType Disabled and Stop-Service; waited for Stopped. Independent CIM showed Stopped/Disabled/PID 0 and registry Start=4. Artifacts: work\memory-20261118\disable-pca.ps1 and disable-result.json. Prior configuration was Manual.

## Task 4: Assess push notification service optimization
Outcome: success

Preference signals: User asked '另外哪个推送通知服务有没有优化的可能' (can the other push notification service be optimized?). Treat this as investigation, not authorization to permanently disable notifications.

Key steps: Distinguished WpnService from per-user WpnUserService_bede8. Restarted the latter via elevated helper; handles 13,259→459→454, private working set 13.4→7.4 MiB, private bytes 33.2→9.2 MiB. Service remained Running/Auto. Available memory fluctuated; not all change attributable to restart. Assistant recommended keeping notifications enabled; long-term leak not proven. Results in work\memory-20261118\wpn-result.json.

## Task 5: Diagnose another high-memory episode excluding known causes (Nov 21)
Outcome: success

Key steps: PcaSvc remained stopped/disabled, process objects normal (364 vs 335 running), notification host had 16,993 handles but only ~13 MiB private working set. RAMMap window capture repeatedly timed out ('FrameArrived timed out', 'window capture timed out'). Used elevated RAMMap.exe with output filename to save work\memory-20261121\memory.rmp, an XML snapshot (~218 MB). Parsed UseCounts/PageUseCounts with Python struct and ElementTree. Driver Locked 3,934.9 MiB; MuMu configuration 6 GiB was a limit, not actual usage. MuMuVMMManage.exe debugvm <VM UUID> statistics '--pattern=/GMM/VM/Allocated/cBasePages' returned 975,463 pages = ~3.72 GiB at 4 KiB/page, consistent with most driver-locked memory. Application private working sets totaled ~6 GiB. Two MuMu readings matched; no sustained leak demonstrated. This episode was different from the PcaSvc incident.

## Task 6: Explain RAMMap Unused
Outcome: success

Preference signals: User asked '还有 1 个多 G 的 Unused 是什么情况' about their screenshot, indicating a need to interpret exact RAMMap rows and columns rather than just provide generic memory advice.

Key steps: Explained Total is not equivalent to active usage. Screenshot showed Unused 1,393,644 K, Active ~12.8 MiB, Standby ~3.1 MiB; Free and Zeroed columns, off to the right, represent reusable memory counted as available. Referenced Microsoft RAMMap documentation; no cleanup needed.

## Task 7: Close PcaSvc and check memory while ignoring MuMu (Dec 28)
Outcome: success

Preference signals: User explicitly requested '现在关闭 PcaSvc，检查一下内存，忽略 mumu 模拟器'. Exclude MuMu from application-level analysis and do not change the emulator. User authorized stopping PcaSvc. It was Running/Manual again on this boot despite the Nov 18 disable; cause of reconfiguration was not established.

Key steps: Elevated helper set PcaSvc Disabled and stopped it, then captured before/after; independent verification showed Stopped/Disabled, registry Start=4. Process objects 524→284, handles initially 673, available memory 2,353→2,173 MiB (no large recovery). Follow-up samples 2,188–2,309 MiB available, commit ~20.4/27.5 GiB, nonpaged pool ~750 MiB. WpnUserService had only 426 handles. Excluding MuMu/Nemu, private working sets totaled 5,931 MiB; Code 1,091, ChatGPT 857, Chrome 770, QQ+QQEX 621, MAA 417 MiB. No recurrence of earlier five-digit service handle counts. Results saved under work\pca-disable-<guid>.json.

Failures and how to do differently: Do not assume every recurrence has the same cause. Private working sets omit driver-locked VM allocations; inspect RAMMap and hypervisor stats when totals do not reconcile. Avoid declaring a leak from a single handle count or attributing all changes in Available to a service restart. A prior disabled setting was later observed as Manual/Running, so verify current state rather than assuming persistence. RAMMap GUI capture failed twice; snapshot-to-file succeeded. Elevated helper launch alone does not establish success; read its result and independently re-query service state.
