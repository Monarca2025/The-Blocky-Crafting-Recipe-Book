# Da al usuario "default-user" items para jugar (Madera x10, Palo x5)
# Ejecuta este script y luego recarga la pagina en el navegador (F5).

$proyecto = $PSScriptRoot
$sql = Join-Path $proyecto "sql\inventario-inicial.sql"

$mysqlExe = $null
foreach ($dir in @("C:\Program Files\MySQL\MySQL Server 8.4\bin", "C:\Program Files\MySQL\MySQL Server 8.0\bin")) {
    $exe = Join-Path $dir "mysql.exe"
    if (Test-Path $exe) { $mysqlExe = $exe; break }
}
if (-not $mysqlExe) {
    Write-Host "No se encontro mysql.exe." -ForegroundColor Red
    exit 1
}

Write-Host "Anadiendo Madera y Palo al inventario del usuario..." -ForegroundColor Cyan
Get-Content $sql | & $mysqlExe -u root blocky_crafting

if ($LASTEXITCODE -ne 0) {
    Write-Host "Si te pide contrasena de MySQL, ejecuta en PowerShell:" -ForegroundColor Yellow
    Write-Host "  Get-Content `"$sql`" | & `"$mysqlExe`" -u root -p blocky_crafting" -ForegroundColor White
    Write-Host "  (te pedira la contrasena de root)" -ForegroundColor Gray
    exit 1
}

Write-Host "Listo. Recarga la pagina en el navegador (F5) y veras Madera x10 y Palo x5." -ForegroundColor Green
