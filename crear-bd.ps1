# Crear la base de datos blocky_crafting y las tablas
# Usa la ruta de MySQL instalado (no hace falta tener mysql en el PATH).

$proyecto = $PSScriptRoot
$schema = Join-Path $proyecto "sql\schema.sql"
$seed = Join-Path $proyecto "sql\seed-example.sql"

# Buscar mysql.exe (MySQL 8.4 o 8.0 en Program Files)
$mysqlExe = $null
foreach ($dir in @("C:\Program Files\MySQL\MySQL Server 8.4\bin", "C:\Program Files\MySQL\MySQL Server 8.0\bin")) {
    $exe = Join-Path $dir "mysql.exe"
    if (Test-Path $exe) { $mysqlExe = $exe; break }
}
if (-not $mysqlExe) {
    Write-Host "No se encontró mysql.exe. Busca en:" -ForegroundColor Red
    Write-Host "  C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe" -ForegroundColor Yellow
    Write-Host "Si está en otra ruta, edita este script y asigna esa ruta a `$mysqlExe" -ForegroundColor Yellow
    exit 1
}

Write-Host "Usando: $mysqlExe" -ForegroundColor Gray
Write-Host "Creando base de datos blocky_crafting..." -ForegroundColor Cyan
& $mysqlExe -u root -e "CREATE DATABASE IF NOT EXISTS blocky_crafting;"

if ($LASTEXITCODE -ne 0) {
    Write-Host "Si root tiene contraseña, ejecuta en PowerShell (cambia TUPASSWORD):" -ForegroundColor Yellow
    Write-Host "  & `"$mysqlExe`" -u root -pTUPASSWORD -e `"CREATE DATABASE IF NOT EXISTS blocky_crafting;`"" -ForegroundColor Yellow
    Write-Host "  Get-Content `"$schema`" | & `"$mysqlExe`" -u root -pTUPASSWORD blocky_crafting" -ForegroundColor Yellow
    Write-Host "  Get-Content `"$seed`" | & `"$mysqlExe`" -u root -pTUPASSWORD blocky_crafting" -ForegroundColor Yellow
    exit 1
}

Write-Host "Creando tablas (schema.sql)..." -ForegroundColor Cyan
Get-Content $schema | & $mysqlExe -u root blocky_crafting

Write-Host "Cargando datos de ejemplo (seed-example.sql)..." -ForegroundColor Cyan
Get-Content $seed | & $mysqlExe -u root blocky_crafting

Write-Host "Listo. Base de datos blocky_crafting creada." -ForegroundColor Green
