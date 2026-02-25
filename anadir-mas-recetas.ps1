# Anade mas recetas e items (Mesa de crafteo, Antorcha, etc.)
# Ejecutar una vez. Usa la misma ruta de MySQL que crear-bd.ps1

$proyecto = $PSScriptRoot
$sql = Join-Path $proyecto "sql\mas-recetas.sql"

$mysqlExe = $null
foreach ($dir in @("C:\Program Files\MySQL\MySQL Server 8.4\bin", "C:\Program Files\MySQL\MySQL Server 8.0\bin")) {
    $exe = Join-Path $dir "mysql.exe"
    if (Test-Path $exe) { $mysqlExe = $exe; break }
}
if (-not $mysqlExe) {
    Write-Host "No se encontro mysql.exe." -ForegroundColor Red
    exit 1
}

Write-Host "Anadiendo mas recetas e items..." -ForegroundColor Cyan
Get-Content $sql | & $mysqlExe -u root blocky_crafting

if ($LASTEXITCODE -ne 0) {
    Write-Host "Si pide contrasena:" -ForegroundColor Yellow
    Write-Host "  Get-Content `"$sql`" | & `"$mysqlExe`" -u root -p blocky_crafting" -ForegroundColor White
    exit 1
}

Write-Host "Listo. Tienes 4 recetas. Recarga la pagina si estaba abierta." -ForegroundColor Green
