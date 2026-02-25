# Instalar Go en Windows con winget
# Ejecutar en PowerShell como usuario normal (o "Ejecutar como administrador" si pide permisos)

Write-Host "Instalando Go (GoLang)..." -ForegroundColor Cyan
winget install GoLang.Go --accept-package-agreements --accept-source-agreements

if ($LASTEXITCODE -eq 0) {
    Write-Host "`nGo instalado. Cierra y vuelve a abrir la terminal, luego ejecuta: go version" -ForegroundColor Green
} else {
    Write-Host "`nSi fallo, instala manualmente desde: https://go.dev/dl/" -ForegroundColor Yellow
    Write-Host "Descarga el .msi para Windows (go1.x.x.windows-amd64.msi) y ejecutalo." -ForegroundColor Yellow
}
