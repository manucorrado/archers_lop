# Also usable on an existing internal kit without rebuilding the game.
function Write-Cmd([string]$path, [string]$content) {
    [IO.File]::WriteAllText($path, ($content -replace '\r?\n', "`r`n") + "`r`n", [Text.Encoding]::ASCII)
}

function Write-TrialLaunchers([string]$OutputRoot, [string]$Version) {
    $kit = Join-Path $OutputRoot "itch\$Version"
    $profiles = 'produccion','dano','taller','prestigio','guardado','atados-base','atados-intermedio','atados-comprados'
    $template = [IO.File]::ReadAllText("$PSScriptRoot\probar.cmd").Replace('@VERSION@',$Version)
    $readme = [IO.File]::ReadAllText("$PSScriptRoot\LEEME.txt").Replace('@VERSION@',$Version)
    [IO.File]::WriteAllText("$kit\LEEME.txt", $readme, [Text.UTF8Encoding]::new($false))
    New-Item -ItemType Directory -Force "$kit\Continuar" | Out-Null
    foreach ($profile in $profiles) {
        Write-Cmd "$kit\Probar-$profile.cmd" $template.Replace('@PROFILE@',$profile)
        Write-Cmd "$kit\Continuar\$profile.cmd" ('@call "%~dp0..\Probar-'+$profile+'.cmd" continuar %*')
        Write-Cmd "$OutputRoot\windows\Probar-$profile.cmd" ('@call "%~dp0..\itch\'+$Version+'\Probar-'+$profile+'.cmd" %*')
    }
}
