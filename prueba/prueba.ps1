# Prueba mínima de CI en Windows real: escribe un resultado verificable.
$ErrorActionPreference = "Stop"
$lineas = @(
  "Windows CI OK"
  "Fecha UTC: $([DateTime]::UtcNow.ToString('yyyy-MM-dd HH:mm:ss'))"
  "Sistema: $([System.Environment]::OSVersion.VersionString)"
  "PowerShell: $($PSVersionTable.PSVersion)"
  "Usuario runner: $env:USERNAME"
)
$lineas | Set-Content -Path "$PSScriptRoot/resultado.txt" -Encoding utf8
Get-Content "$PSScriptRoot/resultado.txt"
