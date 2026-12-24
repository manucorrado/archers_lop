param(
    [ValidateSet('A','B','C','D','E','F','dano','produccion','semillas','brotes1','brotes2','cartas64','cartas80')]
    [string]$Variante = 'E',
    [string]$Godot = 'godot',
    [switch]$Continuar,
    [switch]$RetomarSiExiste,
    [switch]$Comprobar
)

$ErrorActionPreference = 'Stop'
$Variante = if ($Variante.Length -eq 1) { $Variante.ToUpperInvariant() } else { $Variante.ToLowerInvariant() }
if ($Godot -eq 'godot' -and !(Get-Command godot -CommandType Application -ErrorAction SilentlyContinue)) {
    $Godot = Join-Path $HOME 'Documents\Godot_v4.7.2-stable_win64_console.exe'
}
$engine = (Get-Command $Godot -CommandType Application).Source
$root = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$base = if ($Comprobar) { 'build/qa/ensayo-demo' } else { 'build/ensayo-demo' }
$profiles = Join-Path (Join-Path $root $base) $Variante
$pointer = Join-Path $profiles 'actual.txt'
$previous = @($env:APPDATA, $env:LOCALAPPDATA, $env:ARCHER_QA_DIR, $env:ARCHER_TRIAL)
try {
    if ($RetomarSiExiste -and (Test-Path -LiteralPath $pointer)) {
        $last = (Get-Content -LiteralPath $pointer -Raw).Trim()
        if ($last -notmatch '^[0-9a-f]{32}$') { throw 'Identificador de ensayo incorrecto.' }
        $saved = Join-Path (Join-Path $profiles $last) 'Godot\app_userdata\El arquero del claro'
        $Continuar = (Test-Path -LiteralPath "$saved\campaign-a.save") -or (Test-Path -LiteralPath "$saved\campaign-b.save")
    }
    if ($Continuar) {
        if (-not (Test-Path -LiteralPath $pointer)) { throw "No hay ensayo previo de $Variante." }
        $id = (Get-Content -LiteralPath $pointer -Raw).Trim()
        if ($id -notmatch '^[0-9a-f]{32}$') { throw 'Identificador de ensayo incorrecto.' }
        $profile = (Resolve-Path -LiteralPath (Join-Path $profiles $id)).Path
    } else {
        $id = [Guid]::NewGuid().ToString('N')
        $profile = (New-Item -ItemType Directory -Path (Join-Path $profiles $id) -Force).FullName
        Set-Content -LiteralPath $pointer -Value $id -Encoding Ascii
    }
    $env:ARCHER_QA_DIR = $profile
    $env:APPDATA = $profile
    $env:LOCALAPPDATA = $profile
    $env:ARCHER_TRIAL = $Variante
    $options = @()
    $flags = @()
    if ($Comprobar) {
        $options = @('--headless', '--fixed-fps', '60')
        $flags = @('--', '--smoke')
    }
    if ($Continuar) {
        if (-not $flags) { $flags = @('--') }
        $flags += '--continue-trial'
    }
    $log = Join-Path $profile 'godot.log'
    Write-Output "Perfil y registro local de $Variante en $profile"
    & $engine @options --path $root --log-file $log res://tests/windows/demo_trial.tscn @flags
    if ($LASTEXITCODE -ne 0 -or (Select-String -LiteralPath $log -Pattern 'ERROR:|FAIL:' -Quiet) -or
            ($Comprobar -and -not (Select-String -LiteralPath $log -SimpleMatch "PASS: $Variante" -Quiet))) {
        throw "Fallo en el ensayo $Variante. Revisar $log."
    }
} finally {
    $env:APPDATA, $env:LOCALAPPDATA, $env:ARCHER_QA_DIR, $env:ARCHER_TRIAL = $previous
}
