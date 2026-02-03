echo Bienvenida
echo "Nombre de este equipo"
hostname
echo "ip actual"
hostname -ip
echo " Espacio de disco"
df -h /





$nombre = $env:COMPUTERNAME

$ip_completo = ipconfig | Select-String "IPv4"
$ip = $ip_completo[0].ToString().Split(':')[1].Trim()

$info_disco = Get-PSDrive C

Write-Host "Nombre: $nombre"
Write-Host "IP: $ip"
Write-Host "Disco - Usado: $($info_disco.Used) Libre: $($info_disco.Free)"