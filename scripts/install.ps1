#Requires -Version 5.1
<#
.SYNOPSIS
    Cài đặt toàn bộ rules và skills từ Agy-Brain vào cấu hình Antigravity toàn cục trên Windows.
    Tự động backup cấu hình cũ trước khi cập nhật.
#>
param(
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$configRoot = Join-Path $env:USERPROFILE ".gemini\config"
$targetRules = Join-Path $configRoot "rules"
$targetSkills = Join-Path $configRoot "skills"
$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$backupRoot = Join-Path $configRoot "backup-agy-brain-$timestamp"

Write-Host "Repo root   : $repoRoot"
Write-Host "Target root : $configRoot"
if ($DryRun) {
    Write-Host "[DRY RUN] Khong thay doi file thuc te."
}

if (-not (Test-Path "$repoRoot\rules") -or -not (Test-Path "$repoRoot\skills")) {
    throw "Khong tim thay thu muc rules/ hoac skills/ trong $repoRoot"
}

if (-not $DryRun) {
    New-Item -ItemType Directory -Force -Path $targetRules, $targetSkills | Out-Null

    $needBackup = (Test-Path $targetRules) -and ((Get-ChildItem $targetRules -ErrorAction SilentlyContinue).Count -gt 0) -or
                  (Test-Path $targetSkills) -and ((Get-ChildItem $targetSkills -ErrorAction SilentlyContinue).Count -gt 0)

    if ($needBackup) {
        Write-Host "Dang backup cau hinh cu vao: $backupRoot"
        New-Item -ItemType Directory -Force -Path "$backupRoot\rules", "$backupRoot\skills" | Out-Null
        Copy-Item -Path "$targetRules\*" -Destination "$backupRoot\rules\" -Recurse -Force -ErrorAction SilentlyContinue
        Copy-Item -Path "$targetSkills\*" -Destination "$backupRoot\skills\" -Recurse -Force -ErrorAction SilentlyContinue
    }

    # Copy rules
    Copy-Item -Path "$repoRoot\rules\*.md" -Destination $targetRules -Force

    # Copy skills
    Get-ChildItem "$repoRoot\skills" -Directory | ForEach-Object {
        $dstSkill = Join-Path $targetSkills $_.Name
        if (-not (Test-Path $dstSkill)) {
            New-Item -ItemType Directory -Force -Path $dstSkill | Out-Null
        }
        Copy-Item -Path "$($_.FullName)\*" -Destination $dstSkill -Recurse -Force
    }
}

$ruleCount = (Get-ChildItem "$repoRoot\rules" -Filter "*.md" -File).Count
$skillCount = (Get-ChildItem "$repoRoot\skills" -Directory).Count

Write-Host "Hoan tat! Da xu ly $ruleCount rules va $skillCount skills."
Write-Host "Luu y: Khoi dong lai Antigravity de nap lai toan bo rules va skills."
