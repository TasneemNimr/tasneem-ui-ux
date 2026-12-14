# Clean-environment test of install.ps1 using the locally built ZIP.
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
$T = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
New-Item -ItemType Directory "$T\project" | Out-Null
$old = $env:CLAUDE_CONFIG_DIR
$env:CLAUDE_CONFIG_DIR = "$T\config"
$D = "$T\config\skills\tasneem-ui-ux"
$zip = 'dist\tasneem-ui-ux.zip'
function Assert-That($condition, $label) { if (-not $condition) { throw "FAIL: $label" }; Write-Host "PASS: $label" }
function Test-Refused($block) { try { & $block; $false } catch { $true } }
try {
    .\scripts\install.ps1 -Source $zip
    Assert-That (Test-Path "$D\SKILL.md") 'clean install'
    .\scripts\install.ps1 -Source $zip
    Assert-That (Test-Path "$D\SKILL.md") 'reinstall/update unmodified'
    Add-Content "$D\preferences\feedback-log.md" 'mine'
    Assert-That (Test-Refused { .\scripts\install.ps1 -Source $zip }) 'user changes protected'
    Assert-That (Test-Refused { .\scripts\install.ps1 -Uninstall }) 'modified copy not removed without -Force'
    .\scripts\install.ps1 -Source $zip -Force
    Assert-That (Select-String -Path "$T\config\skill-backups\*\preferences\feedback-log.md" -Pattern 'mine' -Quiet) '-Force keeps a backup'
    .\scripts\install.ps1 -Uninstall
    Assert-That (-not (Test-Path $D)) 'uninstall'
    .\scripts\install.ps1 -Project "$T\project" -Source $zip
    Assert-That (Test-Path "$T\project\.claude\skills\tasneem-ui-ux\SKILL.md") 'project install'
} finally {
    $env:CLAUDE_CONFIG_DIR = $old
    Remove-Item $T -Recurse -Force
}
