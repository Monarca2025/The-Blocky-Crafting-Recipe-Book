# Iniciar el servicio de MySQL en Windows
# Ejecutar PowerShell como Administrador si da "acceso denegado"

$servicios = @("MySQL84", "MySQL80", "MySQL")  # Nombres habituales según versión

foreach ($nombre in $servicios) {
    $s = Get-Service -Name $nombre -ErrorAction SilentlyContinue
    if ($s) {
        if ($s.Status -ne "Running") {
            Write-Host "Iniciando servicio: $nombre ..." -ForegroundColor Cyan
            Start-Service -Name $nombre
            Write-Host "MySQL iniciado. Ya puedes ejecutar crear-bd.ps1 o el backend." -ForegroundColor Green
        } else {
            Write-Host "MySQL ($nombre) ya está en ejecución." -ForegroundColor Green
        }
        exit 0
    }
}

Write-Host "No se encontró el servicio MySQL. Prueba:" -ForegroundColor Yellow
Write-Host "1. Abre 'Servicios' (Win+R -> services.msc)" -ForegroundColor White
Write-Host "2. Busca 'MySQL' (MySQL84, MySQL80, etc.)" -ForegroundColor White
Write-Host "3. Clic derecho -> Iniciar" -ForegroundColor White
Write-Host ""
Write-Host "O desde PowerShell como Administrador:" -ForegroundColor White
Write-Host "  Get-Service *mysql*   # ver nombre exacto del servicio" -ForegroundColor Gray
Write-Host "  Start-Service MySQL84   # usa el nombre que aparezca" -ForegroundColor Gray
