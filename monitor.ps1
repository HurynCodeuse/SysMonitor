# Ajout de la surveillance RAM (Code erroné pour l'exercice)
$ram = Get-CimInstance Win32_OperatingSystemERROR | Select-Object @{Name="FreeGB";Expression={"{0:N2}" -f ($_.FreePhysicalMemory/1MB)}}
Write-Host "RAM Libre: $($ram.FreeGB) GB"