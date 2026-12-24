param([switch]$Restore)

$ErrorActionPreference = 'Stop'
$install = Join-Path $env:LOCALAPPDATA 'Programs\YandexMusic'
$asar = Join-Path $install 'resources\app.asar'
$backup = Join-Path $PSScriptRoot 'backup'

if (-not (Test-Path -LiteralPath $install)) { throw 'Yandex Music not found. Install it first.' }
$exe = Get-ChildItem -LiteralPath $install -Filter '*.exe' | Sort-Object Length -Descending | Select-Object -First 1 -ExpandProperty FullName
if (-not (Test-Path -LiteralPath $asar) -or -not $exe) { throw 'Yandex Music not found. Install it first.' }

Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($install, [System.StringComparison]::OrdinalIgnoreCase) } | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 800

if ($Restore) {
  if (-not (Test-Path -LiteralPath (Join-Path $backup 'app.asar'))) { throw 'Backup not found.' }
  Copy-Item -LiteralPath (Join-Path $backup 'app.asar') -Destination $asar -Force
  Copy-Item -LiteralPath (Join-Path $backup 'app.exe') -Destination $exe -Force
  Write-Host 'Restored. Start Yandex Music.'
  exit
}

$ver = (Get-Item -LiteralPath $exe).VersionInfo.ProductVersion
if ($ver -notlike '5.132.0*') { throw "Unsupported version: $ver. Supported: 5.132.0" }

if (-not (Test-Path -LiteralPath $backup)) { New-Item -ItemType Directory -Path $backup | Out-Null }
if (-not (Test-Path -LiteralPath (Join-Path $backup 'app.asar'))) {
  Copy-Item -LiteralPath $asar -Destination (Join-Path $backup 'app.asar')
  Copy-Item -LiteralPath $exe -Destination (Join-Path $backup 'app.exe')
}

$enc = [System.Text.Encoding]::GetEncoding(28591)
$s = $enc.GetString([System.IO.File]::ReadAllBytes($asar))
$pairs = @(
  @('hasPlus:e.hasPlus', 'hasPlus:!0'),
  @('if(!v.isAuthorized||E.isFreeDesktopUser||Z||E.limitedFreePlayback)return t0.e.PREVIEW;if(E.isFreeWebUser)return t0.e.EFFICIENT;', 'if(!v.isAuthorized)return t0.e.PREVIEW;return t0.e.HIGH_QUALITY;'),
  @('isAvailable:!!(null==e?void 0:e.available)', 'isAvailable:!0'),
  @('isAvailable:!!e.available', 'isAvailable:!0')
)
$qLen = $pairs[1][0].Length
$oldQ = 'if(!v.isAuthorized)return t0.e.PREVIEW;return t0.e.EFFICIENT;'.PadRight($qLen)
$newQ = 'if(!v.isAuthorized)return t0.e.PREVIEW;return t0.e.HIGH_QUALITY;'.PadRight($qLen)
if ($s.Contains($oldQ)) { $s = $s.Replace($oldQ, $newQ) }
foreach ($p in $pairs) {
  $from = $p[0]
  $to = $p[1].PadRight($from.Length)
  if ($s.Contains($from)) { $s = $s.Replace($from, $to) }
  elseif (-not $s.Contains($to)) { throw 'Unsupported app version: pattern not found.' }
}
[System.IO.File]::WriteAllBytes($asar, $enc.GetBytes($s))

$bytes = [System.IO.File]::ReadAllBytes($exe)
$idx = $enc.GetString($bytes).IndexOf('dL7pKGdnNz796PbbjQWNKmHXBZaB9tsX')
if ($idx -lt 0) { throw 'Fuse sentinel not found.' }
$fuse = $idx + 32 + 2 + 4
if ($bytes[$fuse] -eq 0x31) {
  $bytes[$fuse] = 0x30
  [System.IO.File]::WriteAllBytes($exe, $bytes)
}
Write-Host 'Patched. Start Yandex Music.'
