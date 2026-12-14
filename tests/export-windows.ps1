# Export all playable Windows variants from one source snapshot.
param([string]$Godot = 'godot', [string]$Template = '')
$ErrorActionPreference = 'Stop'
$engine = (Get-Command $Godot -CommandType Application).Source
$root = Split-Path -Parent $PSScriptRoot
$build = Join-Path $root 'build'
$work = Join-Path $build ('qa\export-' + [guid]::NewGuid().ToString('N'))
$project = Join-Path $work 'project'
$out = Join-Path $work 'out'
$oldAppData = $env:APPDATA
$oldLocal = $env:LOCALAPPDATA
$oldQa = $env:ARCHER_QA_DIR
$utf8 = New-Object Text.UTF8Encoding($false)
$version = (Select-String '^config/version="([0-9.]+)"' "$root\project.godot").Matches.Groups[1].Value
if (!$version) { throw 'Missing project version' }
$kit = "$out\itch\$version"
$profiles = 'produccion','dano','taller','prestigio','guardado','atados-base','atados-comprados'

function Invoke-Engine([string]$name, [string[]]$options) {
    $log = "$work\$name.log"
    # Verify away from the source tree so a missing packed file cannot fall back to disk.
    $base = if ($options -contains '--main-pack') { $env:ARCHER_QA_DIR } else { $project }
    & $engine --headless --path $base --log-file $log @options
    if ($LASTEXITCODE -ne 0 -or !(Test-Path $log) -or (Select-String -Quiet 'ERROR:' $log)) {
        throw "Godot failed during $name. See $log"
    }
}

function Write-Cmd([string]$path, [string]$content) {
    [IO.File]::WriteAllText($path, ($content -replace '\r?\n', "`r`n") + "`r`n", [Text.Encoding]::ASCII)
}

try {
    New-Item -ItemType Directory -Force $project,"$kit\datos","$out\windows","$out\practice","$out\semillero" | Out-Null
    if (!(Test-Path "$build\.gdignore")) { New-Item -ItemType File "$build\.gdignore" | Out-Null }
    foreach ($item in 'assets','scripts','practice','main.tscn','project.godot','export_presets.cfg') {
        Copy-Item -Recurse "$root\$item" $project
    }
    if ($Template) {
        $env:APPDATA = (New-Item -ItemType Directory "$work\editor").FullName
        $env:LOCALAPPDATA = (New-Item -ItemType Directory "$work\cache").FullName
        $runtime = (Resolve-Path -LiteralPath $Template).Path.Replace('\','/')
        $presets = "$project\export_presets.cfg"
        [IO.File]::WriteAllText($presets, [IO.File]::ReadAllText($presets).Replace(
            'custom_template/release=""', ('custom_template/release="' + $runtime + '"')), $utf8)
    }
    $editorProfile = $env:APPDATA
    Invoke-Engine import @('--import')
    $env:APPDATA = $env:ARCHER_QA_DIR = (New-Item -ItemType Directory "$work\supply").FullName
    Invoke-Engine 'prepare-supply' @('--script', "$PSScriptRoot\windows\prepare_supply_trials.gd")
    $variants = @(
        @('windows','Windows Desktop','ArchersLop.exe','res://main.tscn'),
        @('practice','Sala de pruebas Windows','SalaDePruebas.exe','res://practice/practice_room.tscn'),
        @('semillero','Semillero Windows','SemilleroFugitivo.exe','res://practice/semillero/estudio.tscn')
    )
    foreach ($variant in $variants) {
        $folder,$preset,$name,$scene = $variant
        $exe = "$out\$folder\$name"
        $env:APPDATA = $editorProfile
        Invoke-Engine $folder @('--export-release',$preset,$exe)
        $env:APPDATA = $env:ARCHER_QA_DIR = (New-Item -ItemType Directory "$work\$folder").FullName
        # Boot the actual release executable, then inspect the embedded pack with the editor.
        $log = "$work\boot-$folder.log"
        $process = Start-Process -WindowStyle Hidden -Wait -PassThru -FilePath $exe -WorkingDirectory "$out\$folder" `
            -ArgumentList "--headless --quit-after 10 --log-file `"$log`""
        if ($process.ExitCode -ne 0 -or !(Test-Path $log) -or (Select-String -Quiet 'ERROR:' $log)) {
            throw "Cannot start $exe. See $log"
        }
        Invoke-Engine "check-$folder" @('--main-pack',$exe,'--script',"$PSScriptRoot\windows\check_pack.gd",
            '--fixed-fps','60','--quit-after','360','--',$version,$scene)
        if ((Get-FileHash "$work\$folder\scripts.sha256").Hash -ne (Get-FileHash "$work\windows\scripts.sha256").Hash) {
            throw "Shared scripts differ in $folder"
        }
    }

    Copy-Item "$out\windows\ArchersLop.exe","$project\assets\audio\freesound\CREDITOS.md" $kit
    Copy-Item "$work\windows\GODOT.txt" $kit
    foreach ($folder in 'windows','practice','semillero') {
        Copy-Item "$kit\GODOT.txt","$kit\CREDITOS.md" "$out\$folder"
    }
    # Store rehearsal uses the ordinary campaign profile across upgrades. Keep
    # the synthetic save, profile override and developer shortcuts out of it.
    $clean = "$out\itch\ArchersLop-$version-demo-win64.zip"
    Compress-Archive "$kit\ArchersLop.exe","$kit\CREDITOS.md","$kit\GODOT.txt","$PSScriptRoot\windows\JUGAR.txt" $clean
    Copy-Item "$work\windows\arbol10.save" "$kit\datos"
    Copy-Item "$work\supply\atados-base.save","$work\supply\atados-comprados.save" "$kit\datos"
    $config = "[application]`nconfig/use_custom_user_dir=true`nconfig/custom_user_dir_name=`"ArchersLop-Prueba-$version`"`n"
    [IO.File]::WriteAllText("$kit\override.cfg", $config, $utf8)
    $readme = [IO.File]::ReadAllText("$PSScriptRoot\windows\LEEME.txt").Replace('@VERSION@',$version)
    [IO.File]::WriteAllText("$kit\LEEME.txt", $readme, $utf8)
    foreach ($profile in $profiles) {
        $cmd = [IO.File]::ReadAllText("$PSScriptRoot\windows\probar.cmd").Replace('@VERSION@',$version).Replace('@PROFILE@',$profile)
        Write-Cmd "$kit\Probar-$profile.cmd" $cmd
        Write-Cmd "$out\windows\Probar-$profile.cmd" ('@call "%~dp0..\itch\'+$version+'\Probar-'+$profile+'.cmd" %*')
    }
    foreach ($mode in 'horquilla','vaina') {
        Write-Cmd "$out\semillero\Empezar-por-la-$mode.cmd" ('@start "" "%~dp0SemilleroFugitivo.exe" -- --'+$mode)
    }
    Compress-Archive "$kit\*" "$out\itch\ArchersLop-$version-prueba-interna-win64.zip"
    Compress-Archive "$out\semillero\*" "$work\SemilleroFugitivo-Windows.zip"
    Move-Item -LiteralPath "$work\SemilleroFugitivo-Windows.zip" -Destination "$out\semillero"

    # Keep a launchable copy even when Windows locks a previous build in play.
    # These use the regular profiles. The separate test kit keeps its override.
    $versioned = Join-Path $build "versiones\$version"
    foreach ($variant in $variants) {
        $folder = $variant[0]
        $destination = Join-Path $versioned $folder
        New-Item -ItemType Directory -Force $destination | Out-Null
        foreach ($name in $variant[2], 'CREDITOS.md', 'GODOT.txt') {
            Copy-Item -LiteralPath "$out\$folder\$name" -Destination $destination -Force
        }
    }

    # Update independent shortcuts even if one executable is still running.
    $locked = @()
    foreach ($file in Get-ChildItem -LiteralPath $out -Recurse -File) {
        $target = Join-Path $build $file.FullName.Substring($out.Length + 1)
        New-Item -ItemType Directory -Force (Split-Path -Parent $target) | Out-Null
        if ($file.Extension -eq '.exe' -and (Test-Path -LiteralPath $target)) {
            try {
                $handle = [IO.File]::Open($target, 'Open', 'ReadWrite', 'None')
                $handle.Dispose()
            }
            catch [IO.IOException] {
                if (($_.Exception.HResult -band 0xffff) -notin 32, 33) { throw }
                $locked += $target
                continue
            }
        }
        Move-Item -LiteralPath $file.FullName -Destination $target -Force
    }
    foreach ($target in $locked) {
        $alternate = Join-Path $versioned $target.Substring($build.Length + 1)
        Write-Warning "Still in use, left unchanged: $target. Launch $alternate instead."
    }
    Write-Host "Windows $version verified. Packages in $build. Logs in $work"
}
finally {
    $env:APPDATA = $oldAppData
    $env:LOCALAPPDATA = $oldLocal
    $env:ARCHER_QA_DIR = $oldQa
}
