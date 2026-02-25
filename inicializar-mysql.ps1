# Crear carpeta de datos de MySQL e inicializar (solo si no existe)
# EJECUTAR COMO ADMINISTRADOR

$datadir = "C:\Program Files\MySQL\MySQL Server 8.4\data"
$mysqld = "C:\Program Files\MySQL\MySQL Server 8.4\bin\mysqld.exe"

if (-not (Test-Path $mysqld)) {
    Write-Host "No se encontró mysqld.exe. Ajusta la ruta en el script." -ForegroundColor Red
    exit 1
}

if (Test-Path $datadir) {
    $archivos = Get-ChildItem $datadir -ErrorAction SilentlyContinue
    if ($archivos) {
        Write-Host "La carpeta data ya existe y tiene archivos. No se puede inicializar de nuevo." -ForegroundColor Yellow
        Write-Host "Prueba a iniciar el servicio: Start-Service MySQL" -ForegroundColor Yellow
        exit 0
    }
} else {
    Write-Host "Creando carpeta de datos: $datadir" -ForegroundColor Cyan
    New-Item -ItemType Directory -Path $datadir -Force
}

Write-Host "Inicializando base de datos de MySQL (root sin contraseña)..." -ForegroundColor Cyan
Write-Host "Puede tardar un momento." -ForegroundColor Gray
& $mysqld --initialize-insecure --datadir="$datadir"

if ($LASTEXITCODE -ne 0) {
    Write-Host "Error al inicializar. Revisa el mensaje anterior." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Listo. Ahora inicia el servicio:" -ForegroundColor Green
Write-Host "  Start-Service MySQL" -ForegroundColor White
Write-Host ""
Write-Host "Luego ejecuta crear-bd.ps1 para crear la base blocky_crafting." -ForegroundColor Green
Write-Host "El usuario root no tendra contraseña (ideal para desarrollo)." -ForegroundColor Gray
