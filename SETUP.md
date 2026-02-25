# Configuración: Go, base de datos y proyecto

## 1. Go

### Opción A: Script en el proyecto

En **PowerShell** (fuera de Cursor, o en la terminal de Windows):

```powershell
cd "c:\Users\elizabeth.orrego\Desktop\Minecraft\blocky-crafting"
.\instalar-go.ps1
```

Si aparece un aviso de ejecución de scripts, ejecuta antes: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`

### Opción B: Comando directo (PowerShell o CMD)

```powershell
winget install GoLang.Go --accept-package-agreements --accept-source-agreements
```

### Opción C: Instalación manual

1. Entra en **https://go.dev/dl/**
2. Descarga el instalador para Windows: **go1.xx.x.windows-amd64.msi**
3. Ejecuta el .msi y sigue los pasos (instala en la ruta por defecto).
4. Cierra y abre de nuevo la terminal.

### Después de instalar

- **Cierra y vuelve a abrir** la terminal (o Cursor) para que el PATH incluya `go`.
- Comprueba: `go version`

## 2. Base de datos (MySQL instalado)

MySQL 8 está instalado y es compatible con este proyecto (mismo protocolo que TiDB).

### Crear la base de datos y tablas

1. Abre **MySQL Command Line Client** o **MySQL 8.0 Command Line Client** desde el menú Inicio (o usa cualquier cliente MySQL).
2. Conéctate con el usuario `root` y la contraseña que hayas configurado (si el instalador te pidió una).
3. Ejecuta:

```sql
CREATE DATABASE IF NOT EXISTS blocky_crafting;
USE blocky_crafting;
```

4. Luego ejecuta el contenido del archivo `sql/schema.sql` (copiando y pegando, o desde la terminal):

```powershell
Get-Content "c:\Users\elizabeth.orrego\Desktop\Minecraft\blocky-crafting\sql\schema.sql" | mysql -u root -p blocky_crafting
```

(Te pedirá la contraseña de `root`.)

5. (Opcional) Carga ítems y recetas de ejemplo con `sql/seed-example.sql`. Antes descomenta la línea `INSERT INTO recipes` en ese archivo si quieres una receta de ejemplo.

### Variable TIDB_DSN para el backend

Si tu usuario de MySQL es `root` y no tiene contraseña:

```powershell
$env:TIDB_DSN = "root@tcp(127.0.0.1:3306)/blocky_crafting?charset=utf8mb4&parseTime=true"
```

Si tiene contraseña (por ejemplo `mipass`):

```powershell
$env:TIDB_DSN = "root:mipass@tcp(127.0.0.1:3306)/blocky_crafting?charset=utf8mb4&parseTime=true"
```

El backend usa por defecto `root@tcp(127.0.0.1:3306)/blocky_crafting...` si no defines `TIDB_DSN`.

## 3. TiDB (opcional)

Si más adelante usas TiDB en lugar de MySQL:

- TiDB escucha por defecto en el puerto **4000**.
- Define: `$env:TIDB_DSN = "root@tcp(127.0.0.1:4000)/blocky_crafting?charset=utf8mb4&parseTime=true"`
- El esquema en `sql/schema.sql` vale también para TiDB.

## 4. Resumen para ejecutar el proyecto

1. **Terminal nueva** (para que Go esté en el PATH).
2. Base de datos creada y `schema.sql` ejecutado (y opcionalmente `seed-example.sql`).
3. Backend (desde la carpeta del proyecto):
   ```powershell
   cd c:\Users\elizabeth.orrego\Desktop\Minecraft\blocky-crafting
   .\ejecutar-backend.ps1
   ```
   O manualmente:
   ```powershell
   cd c:\Users\elizabeth.orrego\Desktop\Minecraft\blocky-crafting\backend
   go mod tidy
   $env:TIDB_DSN = "root:TUCONTRASEÑA@tcp(127.0.0.1:3306)/blocky_crafting?charset=utf8mb4&parseTime=true"
   go run .
   ```
4. Otra terminal – Frontend:
   ```powershell
   cd c:\Users\elizabeth.orrego\Desktop\Minecraft\blocky-crafting\frontend
   npm run dev
   ```
5. Abre http://localhost:3000 y, con el backend en marcha, la app debería cargar inventario y permitir craftear.
