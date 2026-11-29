param(
    [Parameter(Mandatory = $true)]
    [string]$Msg,
    [switch]$Deploy
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$repo = "qiangsi/after-ai-era-mindmap"

git add -A
$status = git status --porcelain
if ([string]::IsNullOrWhiteSpace($status)) {
    Write-Host "没有需要提交的变更。" -ForegroundColor Yellow
} else {
    git commit -m $Msg
    git push origin main
    Write-Host "已提交并推送：$Msg" -ForegroundColor Green
}

if ($Deploy) {
    gh api -X POST "repos/$repo/pages/builds" | Out-Null
    Write-Host "已触发 GitHub Pages 重新构建。" -ForegroundColor Cyan
    Write-Host "https://qiangsi.github.io/after-ai-era-mindmap/" -ForegroundColor Cyan
}
