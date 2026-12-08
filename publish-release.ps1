# Publish signed APKs to EaseSot/app-releases (public GitHub Release).
# Usage:
#   .\publish-release.ps1 -Tag v0.0.7 -Apks @{
#     universal = 'E:\path\universal-signed.apk'
#     amit      = 'E:\path\amit-signed.apk'
#     admin     = 'E:\path\admin-signed.apk'
#     lollipop  = 'E:\path\lollipop-signed.apk'
#     easepay   = 'E:\path\easepay-signed.apk'
#   } -VersionCode 7 -VersionName '0.0.7'
param(
  [Parameter(Mandatory)][string]$Tag,
  [Parameter(Mandatory)][hashtable]$Apks,
  [Parameter(Mandatory)][int]$VersionCode,
  [Parameter(Mandatory)][string]$VersionName,
  [string]$Repo = 'EaseSlot-apk/EaseApp',
  [string]$Notes = 'Signed release APKs'
)
$ErrorActionPreference = 'Stop'
$keys = @('universal','amit','admin','lollipop','easepay')
$dir = Join-Path $PSScriptRoot '_stage'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$apps = @{}
foreach ($k in $keys) {
  if (-not $Apks[$k]) { throw "Missing APK for $k" }
  $dest = Join-Path $dir "$k.apk"
  Copy-Item -LiteralPath $Apks[$k] -Destination $dest -Force
  $hash = (Get-FileHash $dest -Algorithm SHA256).Hash.ToLower()
  $apps[$k] = @{
    appKey = $k
    versionCode = $VersionCode
    versionName = if ($k -eq 'lollipop' -and $VersionName -notmatch 'lollipop') { "$VersionName-lollipop" } else { $VersionName }
    forceUpdate = $false
    sha256 = $hash
    asset = "$k.apk"
    downloadUrl = "https://github.com/$Repo/releases/latest/download/$k.apk"
  }
}
$meta = @{ updatedAt = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ'); apps = $apps }
$metaPath = Join-Path $PSScriptRoot 'version.json'
$meta | ConvertTo-Json -Depth 6 | Set-Content -Path $metaPath -Encoding utf8
Push-Location $PSScriptRoot
try {
  git add version.json
  git commit -m "Update version.json for $Tag" 2>$null
  git push origin HEAD
} finally { Pop-Location }
$assets = $keys | ForEach-Object { Join-Path $dir "$_.apk" }
gh release create $Tag @assets --repo $Repo --title $Tag --notes $Notes --latest
Write-Host "Published https://github.com/$Repo/releases/tag/$Tag"
