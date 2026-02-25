# Registrar MySQL como servicio de Windows e iniciarlo
# EJECUTAR COMO ADMINISTRADOR (clic derecho en PowerShell -> Ejecutar como administrador)

$mysqlBin = "C:\Program Files\MySQL\MySQL Server 8.4\bin"
if (-not (Test-Path $mysqlBin)) {
    $mysqlBin = "C:\Program Files\MySQL\MySQL Server 8.0\bin"
}
$mysqld = Join-Path $mysqlBin "mysqld.exe"

if (-not (Test-Path $mysqld)) {
    Write-Host "No se encontró mysqld.exe en $mysqlBin" -ForegroundColor Red
    Write-Host "Comprueba la ruta de instalación de MySQL." -ForegroundColor Yellow
    exit 1
}

Write-Host "Registrando MySQL como servicio..." -ForegroundColor Cyan
& $mysqld --install

if ($LASTEXITCODE -ne 0) {
    Write-Host "Si dice 'The service already exists', el servicio ya está instalado." -ForegroundColor Yellow
    Write-Host "Prueba a iniciarlo: Start-Service MySQL84 (o MySQL80)" -ForegroundColor Yellow
} else {
    Write-Host "Servicio instalado. Iniciando..." -ForegroundColor Cyan
    foreach ($nombre in @("MySQL", "MySQL84", "MySQL80")) {
        try { Start-Service -Name $nombre -ErrorAction Stop; Write-Host "Iniciado: $nombre"; break } catch {}
    }
    Write-Host "Comprueba en services.msc (Win+R -> services.msc) que MySQL esté 'En ejecución'." -ForegroundColor Green
}
