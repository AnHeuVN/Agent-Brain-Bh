#Requires -Version 5.1
<#
.SYNOPSIS
    Đồng bộ ngược rules và skills từ cấu hình Antigravity hiện tại (%USERPROFILE%\.gemini\config)
    vào repo Agy-Brain để commit và push lên GitHub.
#>

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$configRoot = Join-Path $env:USERPROFILE ".gemini\config"
$srcRules = Join-Path $configRoot "rules"
$srcSkills = Join-Path $configRoot "skills"

if (-not (Test-Path $srcRules) -or -not (Test-Path $srcSkills)) {
    throw "Khong tim thay $srcRules hoac $srcSkills"
}

Write-Host "Dang dong bo rules tu $srcRules -> $repoRoot\rules"
Copy-Item -Path "$srcRules\*.md" -Destination "$repoRoot\rules\" -Force

Write-Host "Dang dong bo skills tu $srcSkills -> $repoRoot\skills"
Get-ChildItem $srcSkills -Directory | ForEach-Object {
    $skillName = $_.Name
    $dstSkill = Join-Path "$repoRoot\skills" $skillName
    New-Item -ItemType Directory -Force -Path $dstSkill | Out-Null

    Get-ChildItem $_.FullName -Recurse -File | Where-Object {
        $_.FullName -notmatch '\\__pycache__\\' -and $_.Extension -ne '.pyc'
    } | ForEach-Object {
        $rel = $_.FullName.Substring((Join-Path $srcSkills $skillName).Length + 1)
        $outPath = Join-Path $dstSkill $rel
        $outDir = Split-Path $outPath -Parent
        if (-not (Test-Path $outDir)) {
            New-Item -ItemType Directory -Force -Path $outDir | Out-Null
        }
        Copy-Item -Path $_.FullName -Destination $outPath -Force
    }
}

$ruleCount = (Get-ChildItem "$repoRoot\rules" -Filter "*.md" -File).Count
$skillCount = (Get-ChildItem "$repoRoot\skills" -Directory).Count
$fileCount = (Get-ChildItem "$repoRoot\skills" -Recurse -File).Count

Write-Host "Hoan tat dong bo: $ruleCount rules, $skillCount skills ($fileCount files)."
Write-Host "Tiep theo: kiem tra 'git status', 'git diff', sau do commit va push."
