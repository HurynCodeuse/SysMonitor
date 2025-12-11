# Script de surveillance système
Write-Host "--- Démarrage du monitoring ---" -ForegroundColor Cyan

# Récupération de la charge CPU moyenne
$cpu = Get-CimInstance Win32_Processor | Measure-Object -Property LoadPercentage -Average | Select-Object -ExpandProperty Average
Write-Host "Utilisation CPU: $cpu %"