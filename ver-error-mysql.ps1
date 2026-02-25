# Ver por qué no arranca MySQL
# Ejecutar en PowerShell

Write-Host "=== Buscando registro de errores de MySQL ===" -ForegroundColor Cyan

$lugares = @(
    "C:\ProgramData\MySQL\MySQL Server 8.4\Data",
    "C:\ProgramData\MySQL\MySQL Server 8.0\Data",
    "C:\Program Files\MySQL\MySQL Server 8.4\Data"
)

foreach ($dir in $lugares) {
    if (Test-Path $dir) {
        $err = Get-ChildItem $dir -Filter "*.err" -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
        if ($err) {
            Write-Host "`nÚltimas líneas de $($err.FullName):" -ForegroundColor Yellow
            Get-Content $err.FullName -Tail 30
            break
        }
    }
}

Write-Host "`n=== Para ver el error en vivo (PowerShell como ADMINISTRADOR) ===" -ForegroundColor Cyan
Write-Host 'Ejecuta esto y lee el mensaje que salga:' -ForegroundColor White
Write-Host '  & "C:\Program Files\MySQL\MySQL Server 8.4\bin\mysqld" --console' -ForegroundColor Gray
Write-Host "`n(Pulsa Ctrl+C para salir. El mensaje de error suele aparecer al inicio.)" -ForegroundColor Gray
