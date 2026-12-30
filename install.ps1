# Install duy-skill and the two plugins it works with. Safe to run again.
# Messages are ASCII-only because Windows PowerShell 5.1 misreads UTF-8 scripts.
$ErrorActionPreference = 'Stop'

$src = Join-Path $PSScriptRoot 'skills/duy-skill/SKILL.md'
$configDir = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME '.claude' }
$destDir = Join-Path $configDir 'skills/duy-skill'
$dest = Join-Path $destDir 'SKILL.md'
$market = 'claude-plugins-official'

function Invoke-Claude {
    & claude @args
    if ($LASTEXITCODE -ne 0) { throw "Lenh loi: claude $args" }
}

if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    throw "Chua thay lenh 'claude'. Cai Claude Code truoc roi chay lai: https://code.claude.com/docs/en/setup"
}

$installed = (Invoke-Claude plugin list --json) -join "`n"
$markets = (Invoke-Claude plugin marketplace list --json) -join "`n"
if (-not $markets.Contains("`"$market`"")) {
    Invoke-Claude plugin marketplace add "anthropics/$market"
}

foreach ($plugin in 'superpowers', 'mattpocock-skills') {
    if ($installed.Contains("`"$plugin@")) {
        Write-Host "Da co $plugin, bo qua."
    } else {
        Invoke-Claude plugin install "$plugin@$market"
    }
}

New-Item -ItemType Directory -Force -Path $destDir | Out-Null
if ((Test-Path $dest) -and ((Get-FileHash $src).Hash -ne (Get-FileHash $dest).Hash)) {
    $backup = "$dest.bak-$(Get-Date -Format yyyyMMddHHmmss)"
    Copy-Item $dest $backup
    Write-Host "Da luu ban cu: $backup"
}
Copy-Item -Force $src $dest

Write-Host 'Xong. Mo phien Claude Code moi roi go: /duy-skill'
