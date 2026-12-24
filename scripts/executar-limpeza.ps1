# Executar o script com privilégios de Administrador
Write-Host "Executando..."
$script = Join-Path $PSScriptRoot "script.ps1"
Start-Process powershell.exe -Verb RunAs -ArgumentList @(
    "-NoProfile"
    "-ExecutionPolicy"
    "Bypass"
    "-File"
    "`"$script`""
)
