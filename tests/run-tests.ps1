param([string]$Godot = 'godot', [switch]$PrestigeCheckpointsOnly, [switch]$GuionDefinitivo)

$ErrorActionPreference = 'Stop'
$engine = (Get-Command $Godot -CommandType Application).Source
$project = Split-Path -Parent $PSScriptRoot
$tempRoot = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd('\', '/')
$qaRoot = Join-Path $tempRoot ('archer-qa-' + [Guid]::NewGuid().ToString('N'))
$priorAppData = $env:APPDATA
$priorLocalAppData = $env:LOCALAPPDATA
$priorQa = $env:ARCHER_QA_DIR

function Invoke-GameTest([string]$suite, [string]$phase = '') {
    $env:APPDATA = Join-Path $qaRoot $suite
    New-Item -ItemType Directory -Path $env:APPDATA -Force | Out-Null
    $name = $suite
    $phaseArgs = @()
    if ($phase) {
        $name = "$suite-$phase"
        $phaseArgs = @('--', $phase)
    }
    $log = Join-Path $qaRoot "$name.log"
    & $engine --headless --path $project --log-file $log --fixed-fps 60 --script "res://tests/$suite.gd" @phaseArgs
    if ($LASTEXITCODE -ne 0 -or (Select-String -LiteralPath $log -Pattern 'SCRIPT ERROR:|ERROR:|FAIL:' -Quiet)) {
        throw "Falló $name. Revisá la salida de Godot."
    }
    if ($phase -and -not (Select-String -LiteralPath $log -SimpleMatch "PASS: $phase" -Quiet)) {
        throw "El proceso terminó antes de verificar $phase."
    }
}

New-Item -ItemType Directory -Path $qaRoot | Out-Null
try {
    $env:APPDATA = $qaRoot
    $env:LOCALAPPDATA = $qaRoot
    $env:ARCHER_QA_DIR = $qaRoot
    $importLog = Join-Path $qaRoot 'import.log'
    & $engine --headless --path $project --log-file $importLog --import
    if ($LASTEXITCODE -ne 0 -or (Select-String -LiteralPath $importLog -Pattern 'SCRIPT ERROR:|ERROR:' -Quiet)) {
        throw 'Falló la importación de los recursos del juego.'
    }
    if ($GuionDefinitivo) {
        Invoke-GameTest 'release_stories'
    }
    if (-not $PrestigeCheckpointsOnly) {
        foreach ($suite in 'save_recovery', 'act_rules', 'demo_prices', 'upgrade_map', 'panel_layout', 'first_steps_and_records', 'first_prestige', 'return_prestige', 'abundant_bundles', 'brizno_prestige', 'sap_continuity', 'field_feedback', 'sentinel', 'narrative', 'timber_geometry', 'fracture_checkpoint', 'ground_contact', 'telemetry_precision', 'audio_options', 'final_rain', 'fork_boss', 'winged_seeds', 'demo_variants', 'workshop_visit', 'practice_room', 'prototype_smoke') {
            Invoke-GameTest $suite
        }
    }
    # Separate Godot processes resume the same isolated campaign through the start menu.
    foreach ($phase in 'before_claim', 'after_purchase', 'pending_farewell', 'open_farewell', 'finish_farewell', 'after_farewell') {
        Invoke-GameTest 'prestige_checkpoint_journey' $phase
    }
}
finally {
    $env:APPDATA = $priorAppData
    $env:LOCALAPPDATA = $priorLocalAppData
    $env:ARCHER_QA_DIR = $priorQa
    $actual = (Resolve-Path -LiteralPath $qaRoot).Path
    if ([IO.Directory]::GetParent($actual).FullName -eq $tempRoot -and [IO.Path]::GetFileName($actual) -match '^archer-qa-[0-9a-f]{32}$') {
        Remove-Item -Recurse -Force -LiteralPath $actual
    }
}
