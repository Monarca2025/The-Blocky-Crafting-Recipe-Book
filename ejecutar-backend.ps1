# Ejecutar el backend del Blocky Crafting
# Usar en una terminal donde "go" funcione (PowerShell o CMD nueva después de instalar Go)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot\backend

# Opcional: si MySQL tiene contraseña, descomenta y cambia "tupassword":
# $env:TIDB_DSN = "root:tupassword@tcp(127.0.0.1:3306)/blocky_crafting?charset=utf8mb4&parseTime=true"

Write-Host "Iniciando backend en http://localhost:8080 ..." -ForegroundColor Cyan
go run .
