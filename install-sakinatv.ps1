# SakinaTV installer for Windows: installs SakinaTV on an Android TV / Google TV on the same Wi-Fi.
#
#   Double-click Install-SakinaTV.cmd, or in PowerShell:
#   irm https://raw.githubusercontent.com/NatiqApplication/SakinaTV/main/install-sakinatv.ps1 | iex
#
# Before you run it, once on the TV: Settings > Device Preferences > About > press OK on "Build" 7 times,
# then Developer options > turn on "USB debugging" (and "Network debugging" / "Wireless debugging" if shown).
#
# What it does: gets adb (Google's own tool, through winget) if missing, downloads the newest SakinaTV apps from this
# repository's release, installs them (an installed copy is updated in place and keeps its settings), then opens
# "SakinaTV Setup" on the TV to finish. It never uninstalls anything. Optional: Xiaomi's Mi Home app.
param([string]$Tv = "", [switch]$MiHome)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$Release = 'https://github.com/NatiqApplication/SakinaTV/releases/download'

function Say($t) { Write-Host $t -ForegroundColor Cyan }

# 1. adb
function Find-Adb {
    $a = (Get-Command adb -ErrorAction SilentlyContinue).Source
    if ($a) { return $a }
    $a = Get-ChildItem "$env:LOCALAPPDATA\Microsoft\WinGet\Packages" -Recurse -Filter adb.exe -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName
    return $a
}
$adb = Find-Adb
if (-not $adb) {
    Say "Installing Google's adb tool (winget install Google.PlatformTools)..."
    winget install -e --id Google.PlatformTools --accept-source-agreements --accept-package-agreements | Out-Null
    $adb = Find-Adb
    if (-not $adb) { throw "adb could not be installed. Install 'Google.PlatformTools' with winget, then run this again." }
}

# 2. the TV's address
if (-not $Tv) {
    $found = (& $adb mdns services 2>$null) | Select-String '_adb._tcp' | ForEach-Object { ($_ -split '\s+')[-1] } | Select-Object -First 1
    if ($found) { Say "Found a TV with debugging on: $found"; $ans = Read-Host "Use it? (Y/n)"; if ($ans -notmatch '^[nN]') { $Tv = $found } }
}
if (-not $Tv) { $Tv = Read-Host "The TV's address (TV: Settings > Network & Internet > your Wi-Fi), for example 192.168.1.50" }
$Tv = $Tv.Trim()
if ($Tv -notmatch ':') { $Tv = "${Tv}:5555" }

# 3. connect (the TV asks "Allow USB debugging?" the first time)
& $adb connect $Tv | Out-Host
Say "If the TV asks 'Allow USB debugging?', tick 'Always allow' and choose OK."
$ok = $false
for ($i = 0; $i -lt 30; $i++) {
    $state = (& $adb -s $Tv get-state 2>$null)
    if ($state -match 'device') { $ok = $true; break }
    Start-Sleep -Seconds 2
    if ($i % 5 -eq 4) { & $adb connect $Tv | Out-Null }
}
if (-not $ok) { throw "The TV did not allow the connection. Check USB debugging is on and press Allow on the TV, then run this again." }
$model = (& $adb -s $Tv shell getprop ro.product.model).Trim()
Say "Connected to: $model"

# 4. download the newest apps
$dir = Join-Path $env:TEMP "SakinaTV-install"
New-Item -ItemType Directory -Force $dir | Out-Null
Get-ChildItem $dir -Filter *.apk -ErrorAction SilentlyContinue | Remove-Item -Force
foreach ($f in 'version.txt', 'SakinaTV-Screensaver.apk', 'SakinaTV-Home.apk') {
    Say "Downloading $f..."
    Invoke-WebRequest -UseBasicParsing "$Release/apk-latest/$f" -OutFile (Join-Path $dir $f)
}
Say ("SakinaTV version " + (Get-Content (Join-Path $dir 'version.txt') -Raw).Trim())

# 5. install (the settings app first, then the home screen); an installed copy is updated in place.
# Each file is copied to the TV first and checked, then the TV installs it by itself (detached), so a Wi-Fi drop cannot cut an install in half.
function Wait-Tv {
    for ($i = 0; $i -lt 40; $i++) {
        if ((& $adb -s $Tv get-state 2>$null) -match 'device') { return $true }
        & $adb disconnect $Tv 2>$null | Out-Null
        & $adb connect $Tv 2>$null | Out-Null
        Start-Sleep -Seconds 3
    }
    return $false
}
function Install-OnTv($file) {
    $name = Split-Path $file -Leaf
    $remote = "/data/local/tmp/$name"; $log = "/data/local/tmp/sakinatv-install.log"
    $want = (Get-FileHash $file -Algorithm SHA256).Hash.ToLower()
    $copied = $false
    for ($try = 1; $try -le 3 -and -not $copied; $try++) {
        if (-not (Wait-Tv)) { throw "The TV is not answering (off or off Wi-Fi?). Nothing was removed." }
        Say "Copying $name to the TV..."
        & $adb -s $Tv push $file $remote 2>&1 | Out-Null
        $copied = (((& $adb -s $Tv shell sha256sum $remote 2>$null) -split '\s+')[0] -eq $want)
    }
    if (-not $copied) { throw "$name could not be copied to the TV. Nothing was removed." }
    Say "Installing $name... (if the TV asks, choose Install / Install anyway)"
    & $adb -s $Tv shell "rm -f $log; setsid nohup sh -c 'pm install -r $remote > $log 2>&1; rm -f $remote; echo SAKINATV-END >> $log' > /dev/null 2>&1 < /dev/null &" 2>$null | Out-Null
    $out = @()
    for ($i = 0; $i -lt 90; $i++) {
        Start-Sleep -Seconds 2
        if (-not (Wait-Tv)) { throw "The TV stopped answering during the install. Turn it on and run this again (it is safe to repeat)." }
        $out = @(& $adb -s $Tv shell cat $log 2>$null)
        if ($out -match 'SAKINATV-END') { break }
    }
    & $adb -s $Tv shell rm -f $log $remote 2>$null | Out-Null
    $out | Where-Object { $_ -notmatch 'SAKINATV-END' } | Out-Host
    if (-not ($out -match '^Success')) { throw "$name did not install. Nothing was removed from the TV." }
}
foreach ($f in 'SakinaTV-Screensaver.apk', 'SakinaTV-Home.apk') { Install-OnTv (Join-Path $dir $f) }

# 6. optional: Xiaomi's Mi Home (32-bit ARM TVs)
if (-not $MiHome) { $ans = Read-Host "Also install Xiaomi's Mi Home app (smart home devices)? (y/N)"; $MiHome = $ans -match '^[yY]' }
if ($MiHome) {
    $parts = 'mihome-base.apk', 'mihome-split_config.armeabi_v7a.apk', 'mihome-split_config.xhdpi.apk', 'mihome-split_config.ar.apk', 'mihome-split_config.en.apk'
    $abis = (& $adb -s $Tv shell getprop ro.product.cpu.abilist)
    if ($abis -notmatch 'armeabi-v7a') { Say "Mi Home does not fit this TV's processor: install it from the Play Store instead." }
    else {
        $files = @()
        foreach ($p in $parts) { Say "Downloading $p..."; $out = Join-Path $dir $p; Invoke-WebRequest -UseBasicParsing "$Release/mi-home-2.8.0.2/$p" -OutFile $out; $files += $out }
        $out = & $adb -s $Tv install-multiple -r @files 2>&1
        $out | Out-Host
        if ($out -match '^Success') { Say "Mi Home installed." } else { Say "Mi Home did not install (SakinaTV is fine). The Play Store has it too." }
    }
}

# 7. finish on the TV
& $adb -s $Tv shell am start -n sa.sakinatv.home/.setup.SetupActivity | Out-Null
Write-Host ""
Say "Done. On the TV, 'SakinaTV Setup' is open: choose 'Set Up TV' (جهّز التلفزيون) and Allow when asked."
Say "It makes SakinaTV the home screen and sets up the screensaver. Afterwards, turn USB debugging off in Developer options."
Remove-Item $dir -Recurse -Force -ErrorAction SilentlyContinue
