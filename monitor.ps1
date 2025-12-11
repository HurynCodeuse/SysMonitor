# Script de surveillance système
Write-Host "--- Démarrage du monitoring ---" -ForegroundColor Cyan

# Code CPU
$cpu = Get-CimInstance Win32_Processor | Measure-Object -Property LoadPercentage -Average | Select-Object -ExpandProperty Average
Write-Host "Utilisation CPU: $cpu %"

# Code RAM (avec l'erreur volontaire, on la garde pour l'instant)
$ram = Get-CimInstance Win32_OperatingSystemERROR | Select-Object @{Name="FreeGB";Expression={"{0:N2}" -f ($_.FreePhysicalMemory/1MB)}}
Write-Host "RAM Libre: $($ram.FreeGB) GB"