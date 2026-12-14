<#
.SYNOPSIS
Install, update or remove the tasneem-ui-ux skill for Claude Code (Windows).
.EXAMPLE
.\install.ps1
.EXAMPLE
.\install.ps1 -Project C:\my-app
.EXAMPLE
.\install.ps1 -Uninstall
#>
param(
    [string]$Project,
    [string]$Version,
    [string]$Source,
    [switch]$Force,
    [switch]$Uninstall
)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$Name = 'tasneem-ui-ux'
$Repo = 'TasneemNimr/tasneem-ui-ux'

if ($Project) {
    if (-not (Test-Path -LiteralPath $Project -PathType Container)) { throw "Project folder not found: $Project" }
    $Base = Join-Path (Resolve-Path -LiteralPath $Project).Path '.claude'
} elseif ($env:CLAUDE_CONFIG_DIR) {
    $Base = $env:CLAUDE_CONFIG_DIR
} else {
    $Base = Join-Path $HOME '.claude'
}
$Dest = Join-Path $Base "skills\$Name"

function Get-Fingerprint([string]$Dir) {
    $root = (Get-Item -LiteralPath $Dir).FullName
    (Get-ChildItem -LiteralPath $root -Recurse -File -Force |
        Where-Object { $_.Name -ne '.install-manifest' } |
        ForEach-Object { '{0}  {1}' -f (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash, $_.FullName.Substring($root.Length + 1) } |
        Sort-Object) -join "`n"
}
function Test-Unmodified {
    $manifest = Join-Path $Dest '.install-manifest'
    (Test-Path -LiteralPath $manifest) -and ((Get-Content -LiteralPath $manifest -Raw).Trim() -eq (Get-Fingerprint $Dest))
}
function Remove-Installed {
    if (Test-Unmodified) {
        Remove-Item -LiteralPath $Dest -Recurse -Force
    } else {
        $backups = Join-Path $Base 'skill-backups'
        New-Item -ItemType Directory -Force $backups | Out-Null
        $to = Join-Path $backups ('{0}-{1}' -f $Name, (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
        Move-Item -LiteralPath $Dest -Destination $to
        Write-Host "Your previous copy was saved to: $to"
    }
}
function Assert-Safe {
    if ((Test-Path -LiteralPath $Dest) -and -not (Test-Unmodified) -and -not $Force) {
        throw "$Dest has local changes or was not installed by this script. Nothing was changed. Use -Force to back it up and continue."
    }
}

if ($Uninstall) {
    if (-not (Test-Path -LiteralPath $Dest)) { Write-Host "Not installed at $Dest"; return }
    Assert-Safe
    Remove-Installed
    Write-Host "Uninstalled $Name"
    return
}

$Tmp = Join-Path ([IO.Path]::GetTempPath()) ("$Name-" + [guid]::NewGuid())
New-Item -ItemType Directory $Tmp | Out-Null
try {
    if (-not $Source) {
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        if ($Version) { $Url = "https://github.com/$Repo/releases/download/v$Version"; $File = "$Name-v$Version.zip" }
        else { $Url = "https://github.com/$Repo/releases/latest/download"; $File = "$Name.zip" }
        $Source = Join-Path $Tmp $File
        Invoke-WebRequest "$Url/$File" -OutFile $Source -UseBasicParsing
        $sums = Join-Path $Tmp 'SHA256SUMS.txt'
        Invoke-WebRequest "$Url/SHA256SUMS.txt" -OutFile $sums -UseBasicParsing
        $line = Get-Content -LiteralPath $sums | Where-Object { ($_ -split '\s+')[1] -eq $File }
        if (-not $line -or ($line -split '\s+')[0] -ne (Get-FileHash -LiteralPath $Source -Algorithm SHA256).Hash) {
            throw 'Checksum mismatch, nothing installed.'
        }
    }
    if (-not (Test-Path -LiteralPath $Source)) { throw "File not found: $Source" }
    $unpacked = Join-Path $Tmp 'unpacked'
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    [IO.Compression.ZipFile]::ExtractToDirectory((Resolve-Path -LiteralPath $Source).Path, $unpacked)
    $New = Join-Path $unpacked $Name
    $skillFile = Join-Path $New 'SKILL.md'
    if (-not (Test-Path -LiteralPath $skillFile)) { throw "Invalid package: $Name/SKILL.md not found." }
    if (-not (Select-String -LiteralPath $skillFile -Pattern "^name: $Name" -Quiet)) { throw 'Invalid package: unexpected skill name.' }
    $fingerprint = Get-Fingerprint $New

    Assert-Safe
    if (Test-Path -LiteralPath $Dest) { Remove-Installed }
    New-Item -ItemType Directory -Force (Split-Path $Dest) | Out-Null
    Copy-Item -LiteralPath $New -Destination $Dest -Recurse
    Set-Content -LiteralPath (Join-Path $Dest '.install-manifest') -Value $fingerprint -Encoding utf8
    Write-Host "Installed $Name to $Dest"
    Write-Host "Start a new Claude Code session and type: /$Name"
} finally {
    Remove-Item -LiteralPath $Tmp -Recurse -Force -ErrorAction SilentlyContinue
}
