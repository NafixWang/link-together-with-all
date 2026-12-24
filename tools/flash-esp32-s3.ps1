[CmdletBinding()]
param(
    [string]$Port,
    [switch]$CheckOnly,
    [string]$Python,
    [string]$EsptoolDir
)

$ErrorActionPreference = 'Stop'
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$projectDir = Split-Path -Parent $scriptDir
$fwDir = Join-Path $projectDir 'firmware\esp32-s3-2.2.4'
$expected = [ordered]@{
    'bootloader.bin'      = '5585328C73779F3117990B5BFF42559C35E54ABD094CE614CA7AF511CFB4EA78'
    'partition-table.bin' = '5295E8C42D6FB5F95E4E8A185932C6191D27CFC5078322475347E40E71AF815A'
    'ldn_bridge.bin'      = 'A91FC3D11C667E510CA4932650145F457FA8836D62AEE12E62C775BCF29EEEBA'
}

Write-Host 'Checking the GB-Link Switch LDN 2.2.4 ESP32-S3 images...'
foreach ($name in $expected.Keys) {
    $path = Join-Path $fwDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing firmware file: $path" }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
    if ($hash -ne $expected[$name]) { throw "SHA256 mismatch for $name`n  got: $hash`n  expected: $($expected[$name])" }
    Write-Host "[OK] $name  $hash"
}
if ($CheckOnly) {
    Write-Host '[OK] -CheckOnly: hashes verified. No serial port was opened.'
    exit 0
}

if (-not $Python) {
    # Prefer the workspace's bundled runtime when present (the WindowsApps python.exe alias may be a Store stub).
    $fallback = Join-Path $env:USERPROFILE '.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\python\python.exe'
    if (Test-Path -LiteralPath $fallback) { $Python = $fallback }
}
if (-not $Python) {
    $cmd = Get-Command python.exe -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($cmd) { $Python = $cmd.Source }
}
if (-not $Python -or -not (Test-Path -LiteralPath $Python)) { throw 'Python not found. Pass -Python <path to python.exe>.' }

if (-not $EsptoolDir) {
    $candidate = Join-Path (Split-Path -Parent $projectDir) '.pa-local-tools\esptool'
    if (Test-Path -LiteralPath (Join-Path $candidate 'esptool')) { $EsptoolDir = $candidate }
}
if ($EsptoolDir) {
    $env:PYTHONPATH = if ($env:PYTHONPATH) { $EsptoolDir + ';' + $env:PYTHONPATH } else { $EsptoolDir }
}
& $Python -m esptool version | Out-Host
if ($LASTEXITCODE -ne 0) { throw 'esptool is not importable by this Python. Pass -EsptoolDir or install esptool.' }

if (-not $Port) {
    $ports = @([System.IO.Ports.SerialPort]::GetPortNames() | Sort-Object -Unique)
    if ($ports.Count -eq 1) {
        $Port = $ports[0]
        Write-Host "Using the only detected COM port: $Port"
    } elseif ($ports.Count -eq 0) {
        throw 'No COM port found. Connect the ESP32-S3 by its native USB port and retry, or pass -Port COMx.'
    } else {
        throw "Multiple COM ports found: $($ports -join ', '). Pass -Port COMx explicitly."
    }
}

$flashArgs = @(
    '-m','esptool','--chip','esp32s3','--port',$Port,'--baud','460800','--after','hard-reset',
    'write-flash',
    '0x0',      (Join-Path $fwDir 'bootloader.bin'),
    '0x8000',   (Join-Path $fwDir 'partition-table.bin'),
    '0x10000',  (Join-Path $fwDir 'ldn_bridge.bin')
)
Write-Host ("Flashing ESP32-S3 on $Port with GB-Link Switch LDN 2.2.4...")
& $Python @flashArgs
if ($LASTEXITCODE -ne 0) { throw "esptool failed with exit code $LASTEXITCODE" }
Write-Host '[OK] Flash finished.'
Write-Host 'Next: unplug/replug the board. On a desktop Chrome/Edge, use the official GB-Link page to store your own prod.keys (not read by this script).'
