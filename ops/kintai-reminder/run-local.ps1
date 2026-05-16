#Requires -Version 5.1
<#
.SYNOPSIS
  Resend 経由で勤怠リマインドを 1 通だけ送る（GitHub を経由しないローカル検証用）。

.DESCRIPTION
  .env に RESEND_API_KEY / MAIL_TO / MAIL_FROM / KINTAI_URL を設定してください。
  Git for Windows の bash・python3・curl が必要です（bash は PATH がなくても標準インストール先を自動検出します）。

.PARAMETER Slot
  morning（19時側の文面）または evening（21時側の文面）

.EXAMPLE
  .\run-local.ps1 -Slot morning
#>
param(
    [Parameter(Mandatory = $false)]
    [ValidateSet("morning", "evening")]
    [string] $Slot = "morning",

    [string] $Subject = ""
)

$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$envFile = Join-Path $here ".env"

if (-not (Test-Path $envFile)) {
    Write-Host ".env が見つかりません。.env.example をコピーして .env を作成してください。" -ForegroundColor Yellow
    Write-Host "  $envFile"
    exit 1
}

function Import-DotEnv {
    param([string] $Path)
    Get-Content -LiteralPath $Path -Encoding UTF8 | ForEach-Object {
        $line = $_.Trim()
        if ($line -eq "" -or $line.StartsWith("#")) { return }
        $eq = $line.IndexOf("=")
        if ($eq -lt 1) { return }
        $key = $line.Substring(0, $eq).Trim()
        $val = $line.Substring($eq + 1).Trim()
        if ($val.Length -ge 2 -and $val.StartsWith([char]34) -and $val.EndsWith([char]34)) {
            $val = $val.Substring(1, $val.Length - 2)
        }
        Set-Item -Path "Env:$key" -Value $val
    }
}

Import-DotEnv -Path $envFile

$env:REMINDER_KIND = $Slot
if ($Subject -ne "") {
    $env:SUBJECT = $Subject
}

function Resolve-GitBash {
    $cmd = Get-Command bash -ErrorAction SilentlyContinue
    if ($cmd -and $cmd.Source) {
        return $cmd.Source
    }
    $candidates = @(
        Join-Path ${env:ProgramFiles} "Git\bin\bash.exe"
        Join-Path ${env:ProgramFiles(x86)} "Git\bin\bash.exe"
        Join-Path $env:LOCALAPPDATA "Programs\Git\bin\bash.exe"
    )
    foreach ($p in $candidates) {
        if ($p -and (Test-Path -LiteralPath $p)) {
            return $p
        }
    }
    return $null
}

$bashExe = Resolve-GitBash
if (-not $bashExe) {
    Write-Host "bash が見つかりません。Git for Windows をインストールしてください: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "インストール時に「Git from the command line」で PATH に追加すると、このエラーは出にくくなります。" -ForegroundColor Yellow
    exit 1
}

$scriptPath = Join-Path $here "send-resend.sh"
Write-Host "送信: REMINDER_KIND=$Slot （bash: $bashExe）" -ForegroundColor Cyan
& $bashExe $scriptPath
