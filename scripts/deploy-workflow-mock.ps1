# Deploy a single workflow-mock HTML to Surge as https://diagram-{Slug}.surge.sh/
# Requires: Node.js, prior `npx surge login`
param(
  [Parameter(Mandatory = $true)]
  [string]$HtmlPath,
  [string]$Slug = ""
)

$ErrorActionPreference = "Stop"
$resolved = Resolve-Path -Path $HtmlPath -ErrorAction SilentlyContinue
if (-not $resolved) {
  Write-Error "HTML not found: $HtmlPath"
  exit 1
}

if (-not $Slug) {
  $Slug = [System.IO.Path]::GetFileNameWithoutExtension($resolved.Path).ToLowerInvariant()
  $Slug = $Slug -creplace "[^a-z0-9-]+", "-"
  $Slug = $Slug.Trim("-")
}

$domain = "diagram-$Slug.surge.sh"
$stage = Join-Path $env:TEMP ("surge-wfm-" + [guid]::NewGuid().ToString("n").Substring(0, 10))

try {
  New-Item -ItemType Directory -Path $stage -Force | Out-Null
  Copy-Item -LiteralPath $resolved.Path -Destination (Join-Path $stage "index.html") -Force
  Set-Content -Path (Join-Path $stage "robots.txt") -Encoding utf8 -Value "User-agent: *`nDisallow: /`n"

  $url = "https://$domain/"
  Write-Host "Publishing to $url ..." -ForegroundColor Cyan
  npx --yes surge $stage --domain $domain
  Write-Host ""
  Write-Host "Done: $url" -ForegroundColor Green
}
finally {
  Remove-Item -LiteralPath $stage -Recurse -Force -ErrorAction SilentlyContinue
}
