# Atajos de terminal: escribí p<nombre> para abrir un proyecto.
# Abre Windows Terminal con Claude Code + lazygit lado a lado (pestaña 1)
# y una consola en la ruta del proyecto (pestaña 2).
#
# Los proyectos se definen en $HOME\.proyectos.ps1 (archivo local, fuera del repo).

$configPath = Join-Path $HOME ".proyectos.ps1"

if (Test-Path $configPath) {
    . $configPath
} else {
    $proyectos = @{}
    Write-Warning "No encontré $configPath. Copiá proyectos.example.ps1 ahí y editalo."
}

function Abrir-Proyecto($ruta) {
    if (-not (Get-Command wt -ErrorAction SilentlyContinue)) {
        Write-Warning "Windows Terminal (wt) no está instalado."
        return
    }
    $wtArgs = "-w new -d `"$ruta`" claude ; split-pane -V -d `"$ruta`" lazygit ; new-tab -d `"$ruta`" ; focus-tab -t 0"
    Start-Process wt -ArgumentList $wtArgs
}

foreach ($p in $proyectos.GetEnumerator()) {
    $ruta = $p.Value
    Set-Item "function:global:p$($p.Key)" ({ Abrir-Proyecto $ruta }.GetNewClosure())
}
