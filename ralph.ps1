param(
    [int]$MaxIterations = 10
)

$PrdFile = "prd.json"
$ProgressFile = "progress.txt"
$ArchiveDir = "archive"
$LastBranchFile = ".last-branch"
$SessionPath = ".gemini/session"
$InstructionFile = "RALPH_INSTRUCTIONS.md"

# 1. 自动归档逻辑 (100% 复刻 ralph.sh)
if (Test-Path $PrdFile) {
    try {
        $PrdRaw = Get-Content $PrdFile -Raw
        $Prd = $PrdRaw | ConvertFrom-Json
        $CurrentBranch = $Prd.branchName
        
        if (Test-Path $LastBranchFile) {
            $LastBranch = Get-Content $LastBranchFile
            if ($null -ne $CurrentBranch -and $null -ne $LastBranch -and $CurrentBranch -ne $LastBranch) {
                $Date = Get-Date -Format "yyyy-MM-dd"
                $FolderName = $LastBranch -replace "^ralph/", ""
                $ArchiveFolder = Join-Path $ArchiveDir "$Date-$FolderName"
                
                Write-Host "检测到分支变更，正在归档旧任务: $LastBranch" -ForegroundColor Yellow
                if (-not (Test-Path $ArchiveFolder)) { New-Item -ItemType Directory -Path $ArchiveFolder -Force }
                
                if (Test-Path $PrdFile) { Copy-Item $PrdFile $ArchiveFolder }
                if (Test-Path $ProgressFile) { Copy-Item $ProgressFile $ArchiveFolder }
                
                # 重置进度文件 (Here-String 结束符必须行首)
                $Header = @"
# Ralph Progress Log
Started: $(Get-Date)
---
## Codebase Patterns
"@
                $Header | Out-File -FilePath $ProgressFile -Encoding utf8
            }
        }
        
        if ($null -ne $CurrentBranch) {
            $CurrentBranch | Out-File -FilePath $LastBranchFile -Encoding utf8
        }
    } catch {
        Write-Warning "解析 prd.json 失败，跳过归档检查。"
    }
}

# 2. 初始化进度文件 (如果不存在)
if (-not (Test-Path $ProgressFile)) {
    $Header = @"
# Ralph Progress Log
Started: $(Get-Date)
---
## Codebase Patterns
"@
    $Header | Out-File -FilePath $ProgressFile -Encoding utf8
}

Write-Host "Starting Ralph (Gemini Port) - Max iterations: $MaxIterations" -ForegroundColor Cyan

# 3. 循环执行
for ($i = 1; $i -le $MaxIterations; $i++) {
    Write-Host "`n===============================================================" -ForegroundColor Green
    Write-Host "  Ralph Iteration $i of $MaxIterations" -ForegroundColor Green
    Write-Host "===============================================================" -ForegroundColor Green

    # 强制清空上下文 (确保每轮物理上是新的，防止 Context Window 爆炸)
    if (Test-Path $SessionPath) {
        Remove-Item -Recurse -Force $SessionPath
    }

    # 读取指令文件内容 (将全局指令、进度、任务注入给新 Context)
    if (-not (Test-Path $InstructionFile)) {
        Write-Error "找不到指令文件 $InstructionFile"
        break
    }
    $Instructions = Get-Content $InstructionFile -Raw
    $Prompt = "$Instructions`n`n请根据上述指令开始工作。"

    # 执行 Gemini (这里启动新进程)
    $Output = & gemini $Prompt
    
    # 输出到控制台
    $Output | Out-String | Write-Host

    # 检查完成信号 (100% 复刻原版 Stop Condition)
    if ($Output -match "<promise>COMPLETE</promise>") {
        Write-Host "`nRalph completed all tasks!" -ForegroundColor Yellow
        Write-Host "Completed at iteration $i of $MaxIterations" -ForegroundColor Yellow
        exit 0
    }

    Write-Host "`nIteration $i complete. Continuing..." -ForegroundColor Gray
    Start-Sleep -Seconds 2
}

Write-Host "`nRalph reached max iterations ($MaxIterations) without completing all tasks." -ForegroundColor Red
exit 1
