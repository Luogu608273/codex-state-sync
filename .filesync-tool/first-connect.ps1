# First connection for directories without local commit history.
function Invoke-FirstGit {
    param([string]$Directory, [string[]]$GitArgs, [switch]$Capture, [int[]]$Allowed = @(0))
    $old = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try { $output = @(& $script:Git -c core.quotePath=false -c core.longpaths=true -c core.autocrlf=false -C $Directory @GitArgs 2>&1); $code = $LASTEXITCODE }
    finally { $ErrorActionPreference = $old }
    if ($code -notin $Allowed) {
        $output | ForEach-Object { Write-Host $_ }
        $op = 0
        while ($GitArgs[$op] -eq '-c') { $op += 2 }
        throw "首次接入的 Git 操作失败：$($GitArgs[$op])，返回 $code。"
    }
    if ($Capture) { return $output | ForEach-Object { [string]$_ } }
}

# Stream Git's stderr as it arrives, including CR-delimited --progress lines.
function Invoke-FirstTransfer {
    param([string]$Directory, [string[]]$GitArgs, [int]$Attempts = 3)
    $options = @('-c','core.longpaths=true','-c','core.autocrlf=false',
                 '-c','http.lowSpeedLimit=1024','-c','http.lowSpeedTime=60')
    if ($script:GitHubUseGcmForClone) {
        $options += @('-c','credential.https://github.com.helper=', '-c','credential.https://github.com.helper=manager')
    }
    for ($attempt = 1; $attempt -le $Attempts; $attempt++) {
        $last = [datetime]::MinValue
        $retryable = $false
        $old = $ErrorActionPreference
        try {
            $ErrorActionPreference = 'Continue'
            & $script:Git @options -C $Directory @GitArgs 2>&1 | ForEach-Object {
                $line = [string]$_
                if ($line -match 'curl (6|7|16|18|28|35|52|55|56|92)\b|early EOF|unexpected disconnect|timed out|connection reset|could not resolve host|failed to connect|HTTP (408|429|5\d\d)') { $retryable = $true }
                if ($line -and $line -ne 'System.Management.Automation.RemoteException' -and
                    ($line -notmatch '\d+%' -or ([datetime]::Now - $last).TotalSeconds -ge 2)) {
                    Write-Host $line
                    $last = [datetime]::Now
                }
            }
            $code = $LASTEXITCODE
        } finally { $ErrorActionPreference = $old }
        if ($code -eq 0) { return }
        if (-not $retryable) { throw "Git $($GitArgs[0]) 失败（$code），请查看上方错误。" }
        if ($attempt -eq $Attempts) { throw '网络传输中断，请检查网络后重新运行首次接入。' }
        Write-Host "网络中断，即将重试（$attempt/$($Attempts-1)）。" -ForegroundColor Yellow
        Start-Sleep -Seconds (2 * $attempt)
    }
}

function Get-FirstCachePath {
    param([string]$Url)
    $sha = [Security.Cryptography.SHA256]::Create()
    try { $key = [BitConverter]::ToString($sha.ComputeHash($utf8.GetBytes($Url))).Replace('-', '').ToLowerInvariant() }
    finally { $sha.Dispose() }
    return Join-Path $env:LOCALAPPDATA ("FileSync\first-" + $key + '.git')
}

function Get-FirstMissingObjects {
    param([string]$Cache)
    foreach ($line in (Invoke-FirstGit $Cache @('rev-list','--objects','--all','--missing=print') -Capture)) {
        if ($line -match '^\?([0-9a-f]{40}|[0-9a-f]{64})$') { $Matches[1] }
    }
}

function Save-FirstDownload {
    param([string]$Url, [string]$Cache, [string[]]$HelperArgs)
    $marker = Join-Path $Cache 'filesync-cache-v1'
    if (Test-Path -LiteralPath $Cache) {
        $item = Get-Item -LiteralPath $Cache -Force
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -or
            -not (Test-Path -LiteralPath $marker -PathType Leaf) -or
            (Invoke-FirstGit $Cache @('rev-parse','--is-bare-repository') -Capture) -ne 'true' -or
            (Invoke-FirstGit $Cache @('remote','get-url','origin') -Capture) -cne $Url) {
            throw "下载缓存不匹配，请先移走此目录再试：$Cache"
        }
        Write-Host '找到上次的下载，正在检查远程更新。'
        # Refresh only the disposable bare cache, never the user's repository.
        Invoke-FirstTransfer $Cache @('fetch','--progress','--filter=blob:none','--no-auto-maintenance','--prune','origin','+refs/heads/*:refs/heads/*','+refs/tags/*:refs/tags/*')
        $refs = @(Invoke-FirstGit $Cache @('-c','http.lowSpeedLimit=1','-c','http.lowSpeedTime=20','ls-remote','--symref','origin','HEAD') -Capture)
        if ($refs[0] -notmatch '^ref: (refs/heads/\S+)\s+HEAD$') { throw '远程没有可接入的默认分支。' }
        Invoke-FirstGit $Cache @('symbolic-ref','HEAD',$Matches[1])
    } else {
        Write-Host '正在下载提交历史和文件列表。'
        [IO.Directory]::CreateDirectory((Split-Path $Cache)) | Out-Null
        # Publish only an initialized cache. A cancelled clone must not block retries.
        $temp = $Cache + '.tmp-' + [guid]::NewGuid().ToString('N').Substring(0,8)
        try {
            Invoke-FirstTransfer $PSScriptRoot (@('clone','--bare','--filter=blob:none','--progress') + $HelperArgs + @('--',$Url,$temp))
            [IO.File]::WriteAllText((Join-Path $temp 'filesync-cache-v1'), 'FileSync', $utf8)
            [IO.Directory]::Move($temp,$Cache)
        } finally {
            if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Recurse -Force }
        }
    }
    Invoke-FirstGit $Cache @('rev-parse','--verify','HEAD')
    $missing = @(Get-FirstMissingObjects $Cache)
    $total = $missing.Count
    if ($total) { Write-Host "还需下载 $total 个 Git 对象。中断后重新接入可复用已完成的批次。" }
    # Bound each request and the Windows command line. A completed fetch is
    # durable even when a later one fails. Fetch history too for offline use.
    $size = 48
    for ($i = 0; $i -lt $total; $i += $size) {
        $end = [Math]::Min($i + $size, $total)
        Write-Host "正在下载第 $($i+1) 至 $end 个对象，共 $total 个。"
        $batch = $missing[$i..($end-1)]
        Invoke-FirstTransfer $Cache (@('fetch','--progress','--no-tags','--no-write-fetch-head','--no-recurse-submodules','--no-auto-maintenance','--filter=blob:none','origin') + $batch)
    }
    if (@(Get-FirstMissingObjects $Cache).Count) { throw '下载未完成，请重新运行首次接入，补齐缺少的对象。' }
}

function Copy-FirstDownload {
    param([string]$Url, [string]$Cache, [string]$Stage, [string[]]$HelperArgs)
    Write-Host '下载已完成，正在校验本地副本和完整历史。'
    Invoke-FirstGit $PSScriptRoot (@('clone','--no-checkout','--no-hardlinks') + $HelperArgs + @('--',$Cache,$Stage))
    Invoke-FirstGit $Stage @('remote','set-url','origin',$Url)
    # Only the cache is a partial clone. The independent copy must be complete.
    Get-ChildItem -LiteralPath (Join-Path $Stage '.git/objects/pack') -Filter '*.promisor' -File |
        ForEach-Object { Remove-Item -LiteralPath $_.FullName -Force }
    Invoke-FirstGit $Stage @('fsck','--connectivity-only','--no-dangling')
}

function Test-FirstManagedPath {
    param([string]$Path)
    if ($Path -match '(?i)\.(in|exe)$') { return $false }
    if ($Path -match '(^/|\\|:|(^|/)\.\.?(/|$)|(^|/)\.git(/|$)|(^|/)\.system(/|$)|(^|/)(auth\.json|cap_sid)(/|$)|\.sqlite($|-))') { return $false }
    foreach ($part in $Path.Split('/')) {
        if ($part -match '[. ]$|[<>|"*?\x00-\x1f]' -or $part -match '^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(\.|$)') { return $false }
    }
    if ($Path -in @('.gitignore', '.gitattributes', 'AGENTS.md', 'config.toml', '.filesync-preferences.json', '.filesync-chat-list.json', 'hooks.json', 'history.jsonl', 'session_index.jsonl')) { return $true }
    if ($Path -match '^\.chatgpt-projects/[^/]+/AGENTS[.]md$') { return $true }
    if ($Path -match '^\.filesync-tool/([^/]+)$') { return $Matches[1] -in $fileSyncToolFiles }
    return $Path -match '^(\.filesync-memories|\.filesync-memory-archive|sessions|archived_sessions|attachments|rules|skills|prompts|instructions|agents|profiles|hooks|generated_images|visualizations|pets)/'
}

function Get-FirstManagedInventory {
    param([string]$Base)
    $map = @{}
    foreach ($name in @('.gitignore', '.gitattributes', 'AGENTS.md', 'config.toml', '.filesync-preferences.json', '.filesync-chat-list.json', 'hooks.json', 'history.jsonl', 'session_index.jsonl')) {
        $path = Join-Path $Base $name
        if (Test-Path -LiteralPath $path) {
            $item = Get-Item -LiteralPath $path -Force
            if ($item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw "受管文件路径被目录或链接占用：$name" }
            $map[$name] = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant()
        }
    }
    foreach ($name in @('.filesync-memories', 'sessions', 'archived_sessions', 'attachments', 'rules', 'skills', 'prompts', 'instructions', 'agents', 'profiles', 'hooks', 'generated_images', 'visualizations', 'pets', '.filesync-tool', '.filesync-memory-archive')) {
        $path = Join-Path $Base $name
        if (-not (Test-Path -LiteralPath $path)) { continue }
        if (-not (Test-Path -LiteralPath $path -PathType Container)) { throw "受管目录路径被文件占用：$name" }
        $files = Get-MemoryInventory $path
        foreach ($relative in $files.Keys) {
            $full = $name + '/' + $relative
            if (Test-FirstManagedPath $full) { $map[$full] = $files[$relative] }
        }
    }
    $projects = Join-Path $Base '.chatgpt-projects'
    if (Test-Path -LiteralPath $projects) {
        $parent = Get-Item -LiteralPath $projects -Force
        if (-not $parent.PSIsContainer -or ($parent.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw '项目指令目录不能是链接或文件。' }
        foreach ($project in @(Get-ChildItem -LiteralPath $projects -Force -Directory)) {
            if ($project.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw '项目指令含链接。' }
            $path = Join-Path $project.FullName 'AGENTS.md'
            if (Test-Path -LiteralPath $path) {
                $item = Get-Item -LiteralPath $path -Force
                if ($item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw '项目 AGENTS.md 不能是链接或目录。' }
                $relative = '.chatgpt-projects/' + $project.Name + '/AGENTS.md'
                if (Test-FirstManagedPath $relative) { $map[$relative] = (Get-FileHash -LiteralPath $path).Hash.ToLowerInvariant() }
            }
        }
    }
    return $map
}

function Assert-FirstDocumentPath {
    param([string]$Path)
    if (-not $Path -or $Path -match '(^/|\\|:|//|/$|(^|/)\.\.?(/|$)|(^|/)(\.git|git~1)(/|$))') { throw "文档路径不安全：$Path" }
    foreach ($part in $Path.Split('/')) {
        if ($part -match '[. ]$|[<>|"*?\x00-\x1f]' -or $part -match '^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(\.|$)') { throw "文档路径不适用于 Windows：$Path" }
    }
}

function Install-FirstDocuments {
    param([string]$Live, [string]$Stage, [string[]]$Paths)
    Write-Host '正在检查同名文件和空目录，本机独有的文件将保留。'
    $dirs = @{}
    $files = @{}
    $new = New-Object 'System.Collections.Generic.List[string]'
    foreach ($path in $Paths) {
        if ($files.ContainsKey($path)) { throw "远程文件名在 Windows 下重复：$path" }
        $files[$path] = $true
    }
    $empty = @()
    if ($files.ContainsKey('.filesync-empty-dirs.json')) {
        $manifest = [IO.File]::ReadAllText((Join-Path $Stage '.filesync-empty-dirs.json'))
        if ($manifest.Trim() -notmatch '^\[') { throw '空目录清单格式有误。' }
        $empty = @(ConvertFrom-Json -InputObject $manifest | ForEach-Object { $_ })
    }
    foreach ($dir in $empty) {
        if ($dir -isnot [string] -or $files.ContainsKey($dir)) { throw '空目录清单与远程文件冲突。' }
    }
    foreach ($path in @($Paths) + @($empty)) {
        if ($path -isnot [string]) { throw '空目录清单包含无效路径。' }
        Assert-FirstDocumentPath $path
        $relative = ''
        foreach ($part in $path.Split('/')) {
            if ($relative) { $relative += '/' }
            $relative += $part
            if ($relative -eq $path -and $files.ContainsKey($path)) { break }
            if ($dirs.ContainsKey($relative)) { continue }
            $dir = Join-Path $Live $relative
            if ($files.ContainsKey($relative) -or $dir.Length -ge 248) { throw "文档目录冲突或过长：$relative" }
            if (Test-Path -LiteralPath $dir) {
                $item = Get-Item -LiteralPath $dir -Force
                if (-not $item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -or
                    (Test-Path -LiteralPath (Join-Path $dir '.git'))) { throw "文档目标含链接、嵌套仓库或文件冲突：$relative" }
            }
            $dirs[$relative] = $true
        }
        if (-not $files.ContainsKey($path)) { continue }
        $to = Join-Path $Live $path
        if ($to.Length -ge 260) { throw "文档路径过长：$path" }
        if (-not (Test-Path -LiteralPath $to)) { $new.Add($path); continue }
        $item = Get-Item -LiteralPath $to -Force
        if ($item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -or
            (Get-FileHash -LiteralPath $to).Hash -ne (Get-FileHash -LiteralPath (Join-Path $Stage $path)).Hash) {
            throw "本机与远程同名但内容不同或目标为目录、链接：$path。未覆盖本机文件，请先另存并移开冲突项再重试。"
        }
    }
    $gitDir = Join-Path $Live '.git'
    $previous = $null
    $added = New-Object 'System.Collections.Generic.List[string]'
    $created = New-Object 'System.Collections.Generic.List[string]'
    Invoke-FirstGit $Stage @('config','core.autocrlf','false')
    Invoke-FirstGit $Stage @('config','pull.ff','only')
    try {
        Write-Host "正在接入文档，新增 $($new.Count) 个文件。"
        foreach ($relative in ($dirs.Keys | Sort-Object Length)) {
            $dir = Join-Path $Live $relative
            if (-not [IO.Directory]::Exists($dir)) {
                [IO.Directory]::CreateDirectory($dir) | Out-Null
                $created.Add($dir)
            }
        }
        foreach ($path in $new) {
            $to = Join-Path $Live $path
            [IO.File]::Copy((Join-Path $Stage $path), $to, $false)
            $added.Add($path)
        }
        if (Test-Path -LiteralPath $gitDir) {
            Assert-FirstRepository $Live
            $backup = Join-Path (Split-Path $Live) ('.fs-backups/documents-' + [guid]::NewGuid().ToString('N'))
            [IO.Directory]::CreateDirectory($backup) | Out-Null
            [IO.File]::WriteAllText((Join-Path $backup 'source-path.txt'), $Live, $utf8)
            $save = Join-Path $backup 'original-outer-git'
            [IO.Directory]::Move($gitDir, $save)
            $previous = $save
            Write-Host "原初始化仓库已备份：$save"
        }
        [IO.Directory]::Move((Join-Path $Stage '.git'), $gitDir)
    } catch {
        if ($previous) { [IO.Directory]::Move($previous, $gitDir) }
        foreach ($path in $added) {
            $to = Join-Path $Live $path
            if ([IO.File]::Exists($to) -and (Get-FileHash -LiteralPath $to).Hash -eq (Get-FileHash -LiteralPath (Join-Path $Stage $path)).Hash) {
                Remove-Item -LiteralPath $to -Force
            }
        }
        for ($i = $created.Count-1; $i -ge 0; $i--) {
            try { [IO.Directory]::Delete($created[$i], $false) } catch { }
        }
        throw
    }
    Write-Host '文档首次接入完成。已恢复空目录，保留本机文件，未提交或上传。' -ForegroundColor Green
}

function Remove-FirstDownload {
    param([string]$Cache)
    if (-not $Cache) { return }
    try {
        $item = Get-Item -LiteralPath $Cache -Force
        if ($item.Parent.FullName -ne (Join-Path $env:LOCALAPPDATA 'FileSync') -or
            $item.Name -notmatch '^first-[0-9a-f]{64}\.git$' -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -or
            [IO.File]::ReadAllText((Join-Path $Cache 'filesync-cache-v1')) -cne 'FileSync') { throw '缓存标记无效。' }
        Remove-Item -LiteralPath $item.FullName -Recurse -Force
    }
    catch { Write-Warning "导入成功，未能清理下载缓存：$Cache" }
}

function Get-FirstLocalChatsToKeep {
    param([hashtable]$Original, [hashtable]$Incoming)
    $kept = @{}
    $remoteById = @{}
    $rollout = '^rollout-.+-([0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12})\.jsonl(?:\.zst)?$'
    foreach ($path in $Incoming.Keys) {
        if ($path -match '^(sessions|archived_sessions)/' -and (Split-Path $path -Leaf) -match $rollout) {
            $remoteById[$Matches[1]] = $path
        }
    }
    foreach ($path in $Original.Keys) {
        if ($path -notmatch '^(sessions|archived_sessions|attachments)/') { continue }
        if ($Incoming.ContainsKey($path) -and $Incoming[$path] -cne $Original[$path]) {
            throw "本机与远程的同名聊天文件内容不同，未替换任何文件。请先处理冲突：$path"
        }
        if ($path -notmatch '^attachments/' -and (Split-Path $path -Leaf) -match $rollout) {
            $other = $remoteById[$Matches[1]]
            if ($other -and $other -ine $path) {
                throw "同一聊天片段在远程和本机的路径不同，未替换任何文件。请先处理冲突：$path"
            }
        }
        $kept[$path] = $Original[$path]
    }
    return $kept
}

function Merge-FirstChatIndex {
    param([string]$Live, [string]$Stage)
    $name = 'session_index.jsonl'
    $local = Join-Path $Live $name
    $remote = Join-Path $Stage $name
    if (-not (Test-Path -LiteralPath $local -PathType Leaf)) { return $null }
    $lines = @()
    if (Test-Path -LiteralPath $remote -PathType Leaf) { $lines = [IO.File]::ReadAllLines($remote, $utf8) }
    $remoteIds = @{}
    foreach ($line in $lines) {
        if ($line.Trim()) {
            $record = ConvertFrom-Json -InputObject $line
            if ($record.id) { $remoteIds[[string]$record.id] = $true }
        }
    }
    $extra = @(
        foreach ($line in [IO.File]::ReadAllLines($local, $utf8)) {
            if (-not $line.Trim()) { continue }
            $record = ConvertFrom-Json -InputObject $line
            if ($record.id -and -not $remoteIds.ContainsKey([string]$record.id)) { $line }
        }
    )
    if ($extra.Count) { return (($lines + $extra) -join [char]10) + [char]10 }
    return $null
}

function Assert-FirstRepository {
    param([string]$Live)
    if ((Get-Item -LiteralPath $live -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) { throw '首次接入目录不能是链接。' }
    $outerGit = Join-Path $live '.git'
    if (Test-Path -LiteralPath $outerGit) {
        if (-not (Test-Path -LiteralPath $outerGit -PathType Container) -or
            ((Get-Item -LiteralPath $outerGit -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw '首次接入不支持链接或工作树形式的外层 .git。' }
        if (Test-Path -LiteralPath (Join-Path $outerGit 'index.lock')) { throw '目标仓库有 Git 锁，请稍后重试。' }
        if (@(Invoke-FirstGit $live @('for-each-ref','--count=1','--format=%(objectname)') -Capture).Count) { throw '目标已有 Git 历史或引用，请用普通下载或同步。原仓库保留。' }
        $head = @(Invoke-FirstGit $live @('rev-parse', '--verify', '--quiet', 'HEAD') -Capture -Allowed @(0,1,128))
        if ($head.Count) { throw '目标已有外层 Git 提交历史，不能重复首次接入。日常请选择下载或同步；恢复聊天请选择主菜单 10。原仓库保留。' }
    }
}

function Start-FirstConnect {
    if ($NonInteractive) { throw '首次接入只能手动运行，定时任务不能执行。' }
    $live = $script:Root
    $documents = $Target -eq 'Documents'
    Assert-FirstRepository $live
    $outerGit = Join-Path $live '.git'
    $url = $RemoteUrl
    if (-not $url -and (Test-Path -LiteralPath $outerGit)) {
        $remotes = @(Invoke-FirstGit $live @('remote') -Capture)
        if ('origin' -in $remotes) { $url = [string](Invoke-FirstGit $live @('remote', 'get-url', 'origin') -Capture) }
    }
    if (-not $url -and $documents) { $url = Read-Host '粘贴已有的文档仓库地址（不要填 .codex 仓库地址）' }
    elseif (-not $url) { $url = Read-Host '粘贴已有的 .codex 同步仓库地址（此操作以远程为准，本机受管文件先备份）' }
    if ([string]::IsNullOrWhiteSpace($url)) { throw '未填写远程仓库地址，未导入任何文件。' }
    $url = $url.Trim()
    if ($url -match '^(github_pat_|gh[pousr]_)' -or $url -match '^https?://[^/]*:[^/]*@') { throw '请勿在地址中输入令牌，使用 GitHub Token 请选 14。' }
    Write-Host '正在检查仓库地址和读取权限。'
    Ensure-GitHubAccess $url -FirstConnection
    $cache = $null
    $cacheLock = $null
    $held = $false
    # Keep paths short for Windows PowerShell/.NET as well as Git.
    $parent = $env:USERPROFILE
    if ($documents) { $parent = Split-Path $live }
    $stage = Join-Path $parent ('.fs-' + [Guid]::NewGuid().ToString('N').Substring(0,12))
    $backup = $null
    $changed = $false
    $newGit = $false
    $oldGit = $false
    $incoming = @{}
    $original = @{}
    $memory = @{}
    try {
        Write-Host '正在下载远程版本，本机文件尚未改动。'
        $helperArgs = @()
        if ($script:GitHubUseGcmForClone) { $helperArgs = @('--config', 'credential.https://github.com.helper=', '--config', 'credential.https://github.com.helper=manager') }
        if (Get-GitHubRemote $url) {
            $cache = Get-FirstCachePath $url
            $cacheLock = New-Object Threading.Mutex($false, ('Local\FileSync-' + [IO.Path]::GetFileName($cache)))
            try { $held = $cacheLock.WaitOne(0) } catch [Threading.AbandonedMutexException] { $held = $true }
            if (-not $held) { throw '该仓库已有首次下载任务正在运行。' }
            Save-FirstDownload $url $cache $helperArgs
            Copy-FirstDownload $url $cache $stage $helperArgs
        } else {
            Invoke-FirstTransfer $PSScriptRoot @('clone','--no-checkout','--progress','--',$url,$stage)
        }
        Write-Host '正在检查远程文件范围和路径。'
        Invoke-FirstGit $stage @('rev-parse', '--verify', 'HEAD')
        $entries = @(Invoke-FirstGit $stage @('ls-tree', '-r', '--full-tree', 'HEAD') -Capture)
        $remotePaths = New-Object 'System.Collections.Generic.List[string]'
        foreach ($entry in $entries) {
            if ($entry -notmatch '^([0-9]+) ([a-z]+) [0-9a-f]+\t(.+)$') { throw '远程树存在不支持的条目。' }
            $mode = $Matches[1]
            $path = $Matches[3]
            if ($mode -notin @('100644', '100755')) { throw "远程含链接或嵌套仓库：$path" }
            if ($documents) {
                Assert-FirstDocumentPath $path
                if ($path -match '(^\.filesync-memories/|\.(in|exe|rmp)$|(^|/)data/repairs/[^/]+/(previous-[^/]+-driver|runtime-[0-9][^/]*)/)') {
                    throw "远程含非文档同步范围的文件：$path。请确认使用的是文档仓库，并在原电脑更新同步范围。"
                }
            } elseif (-not (Test-FirstManagedPath $path)) {
                throw "远程含超出首次接入范围的文件、链接或 gitlink：$path。请先在原电脑用新版工具上传并检查同步范围。"
            }
            $remotePaths.Add($path)
        }
        if (-not $documents -and '.filesync-memories/manifest.json' -notin $remotePaths) { throw '远程尚无新版记忆快照，请先在原电脑用新版工具上传。' }
        Invoke-FirstGit $stage @('read-tree', 'HEAD')
        foreach ($path in $remotePaths) {
            if ((Join-Path $stage $path).Length -ge 260) { throw '首次接入临时路径仍超过 Windows 路径限制，未替换本机文件。请使用更短的用户目录。' }
        }
        Write-Host "正在解包 $($remotePaths.Count) 个文件并校验快照。"
        Invoke-FirstGit $stage @('checkout-index', '-a')
        if ($documents) {
            Install-FirstDocuments $live $stage $remotePaths.ToArray()
            Remove-FirstDownload $cache
            return
        }
        $script:Root = $stage
        Update-CodexRules
        Check-CodexConfig
        $snapshot = Read-CheckedSnapshot @{ Snapshot = (Join-Path $stage '.filesync-memories') }
        if ($null -eq $snapshot) { throw '远程记忆快照无效。' }
        $incoming = Get-FirstManagedInventory $stage
        $script:Root = $live
        Write-Host '正在检查和备份本机受管文件。'
        $original = Get-FirstManagedInventory $live
        $keptChats = Get-FirstLocalChatsToKeep $original $incoming
        $mergedIndex = Merge-FirstChatIndex $live $stage
        $memory = Get-MemoryInventory (Join-Path $live 'memories')
        foreach ($path in $incoming.Keys) {
            $destination = Join-Path $live $path
            if (Test-Path -LiteralPath $destination -PathType Container) { throw "远程文件目标被本机目录占用，未导入：$path" }
        }
        $backup = Join-Path $env:USERPROFILE ('.fs-backups/' + (Get-Date -Format 'yyyyMMdd-HHmmss') + '-' + [Guid]::NewGuid().ToString('N').Substring(0,4))
        foreach ($path in $original.Keys) {
            if ((Join-Path (Join-Path $backup 'files') $path).Length -ge 260) { throw '首次接入备份路径超过 Windows 路径限制，未替换本机文件。' }
        }
        foreach ($path in $memory.Keys) {
            if ((Join-Path (Join-Path $backup 'files/memories') $path).Length -ge 260) { throw '首次接入记忆备份路径超过 Windows 路径限制，未替换本机文件。' }
        }
        [IO.Directory]::CreateDirectory($backup) | Out-Null
        [IO.File]::WriteAllText((Join-Path $backup 'source-path.txt'), $live, $utf8)
        $backupFiles = Join-Path $backup 'files'
        Copy-MemoryFiles $live $backupFiles $original
        Copy-MemoryFiles (Join-Path $live 'memories') (Join-Path $backupFiles 'memories') $memory
        Write-MemoryMap (Join-Path $backup 'managed-manifest.json') $original
        Write-MemoryMap (Join-Path $backup 'memory-manifest.json') $memory
        $saved = Get-FirstManagedInventory $backupFiles
        $savedMemory = Get-MemoryInventory (Join-Path $backupFiles 'memories')
        $current = Get-FirstManagedInventory $live
        $currentMemory = Get-MemoryInventory (Join-Path $live 'memories')
        if ((Get-MapText $saved) -cne (Get-MapText $original) -or
            (Get-MapText $savedMemory) -cne (Get-MapText $memory) -or
            (Get-MapText $current) -cne (Get-MapText $original) -or
            (Get-MapText $currentMemory) -cne (Get-MapText $memory)) { throw '备份校验失败或本机内容仍在变化，未导入远程。' }
        Write-Host ("本机受管文件已备份：" + $backup)
        Write-Host '正在导入文件并恢复记忆。'
        Assert-FirstRepository $live
        if ($live -ieq ([IO.Path]::GetFullPath($liveCodex).TrimEnd('\','/')) -and (Get-Process -Name codex -ErrorAction SilentlyContinue)) {
            throw '下载期间 Codex 已启动。请退出后再选 9，本次已下载的内容会保留。'
        }
        $changedOriginal = @{}
        foreach ($path in $original.Keys) {
            if (-not $keptChats.ContainsKey($path)) { $changedOriginal[$path] = $original[$path] }
        }
        foreach ($path in $keptChats.Keys) { $incoming.Remove($path) }
        $changed = $true
        if (Test-Path -LiteralPath $outerGit) {
            [IO.Directory]::Move($outerGit, (Join-Path $backup 'original-outer-git'))
            $oldGit = $true
        }
        foreach ($path in $changedOriginal.Keys) { Remove-Item -LiteralPath (Join-Path $live $path) -Force }
        [IO.Directory]::Move((Join-Path $stage '.git'), $outerGit)
        $newGit = $true
        Copy-MemoryFiles $stage $live $incoming
        if ($null -ne $mergedIndex) { [IO.File]::WriteAllText((Join-Path $live 'session_index.jsonl'), $mergedIndex, $utf8) }
        Invoke-Git @('config', 'core.autocrlf', 'false')
        Invoke-Git @('config', 'pull.ff', 'only')
        # Explicit remote-first import: the current memory is already verified in backup.
        Write-MemoryMap (Join-Path $outerGit 'filesync-memories-baseline.json') $memory
        Restore-MemorySnapshot
        Remove-FirstDownload $cache
        if ($keptChats.Count) { Write-Host "已保留 $($keptChats.Count) 个本机聊天文件。" }
        Write-Host '首次接入完成：已采用远程历史和受管文件，记忆已恢复；没有创建提交或上传。' -ForegroundColor Green
        Write-Host ("原文件备份：" + $backup)
        Write-Host '本机认证、数据库、缓存和原 memories/.git 保留。使用前请检查 config.toml 的本机路径；回主菜单选 10 恢复聊天正文、索引和标题；11 恢复偏好、项目和置顶。'
    } catch {
        $failure = $_.Exception.Message
        $script:Root = $live
        if ($changed) {
            try {
                foreach ($path in $incoming.Keys) {
                    $target = Join-Path $live $path
                    if (Test-Path -LiteralPath $target -PathType Leaf) { Remove-Item -LiteralPath $target -Force }
                }
                $nowMemory = Get-MemoryInventory (Join-Path $live 'memories')
                foreach ($path in $nowMemory.Keys) { Remove-Item -LiteralPath (Join-Path (Join-Path $live 'memories') $path) -Force }
                Copy-MemoryFiles (Join-Path $backup 'files') $live $changedOriginal
                Copy-MemoryFiles (Join-Path $backup 'files/memories') (Join-Path $live 'memories') $memory
                if ($newGit) { [IO.Directory]::Move($outerGit, (Join-Path $backup 'failed-import-git')) }
                if ($oldGit) { [IO.Directory]::Move((Join-Path $backup 'original-outer-git'), $outerGit) }
                Write-Host '导入未完成，已还原本机受管文件。' -ForegroundColor Yellow
            } catch { Write-Host ('自动还原未完成，请从备份恢复：' + $backup) -ForegroundColor Red }
        }
        if ($backup) { throw ($failure + '。原文件备份：' + $backup) }
        throw $failure
    } finally {
        $script:Root = $live
        if ($held) { $cacheLock.ReleaseMutex() }
        if ($cacheLock) { $cacheLock.Dispose() }
        if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
    }
}
