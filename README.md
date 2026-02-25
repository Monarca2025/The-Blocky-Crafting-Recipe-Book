# The Blocky Crafting Recipe-Book

Gestor de recetas de crafteo y almacenamiento de inventario con estilo voxel. Frontend en **SolidStart**, backend en **Go (Echo)** y base de datos **TiDB**.

## Estructura del repo

```
blocky-crafting/
├── frontend/     # SolidStart (Solid.js)
├── backend/      # Go + Echo
├── sql/          # Esquema y seeds TiDB
└── README.md
```

## Requisitos

- **Node.js** 18+ (frontend)
- **Go** 1.21+ (backend)
- **TiDB** o **MySQL** 8 (mismo protocolo; el backend usa puerto 3306 por defecto para MySQL)

**Configuración detallada** (instalación de Go, MySQL, variables de entorno): ver [SETUP.md](./SETUP.md).

## Base de datos (TiDB)

1. Crear la base de datos y tablas:

```bash
mysql -h <host> -P 4000 -u root < sql/schema.sql
```

2. (Opcional) Cargar ítems y recetas de ejemplo:

```bash
mysql -h <host> -P 4000 -u root blocky_crafting < sql/seed-example.sql
```

3. Variable de entorno para el backend:

- `TIDB_DSN`: DSN de conexión, ej. `root@tcp(127.0.0.1:4000)/blocky_crafting?charset=utf8mb4&parseTime=true`

## Backend (Go + Echo)

```bash
cd backend
go mod tidy
export TIDB_DSN="root@tcp(127.0.0.1:4000)/blocky_crafting?charset=utf8mb4&parseTime=true"
go run .
```

Por defecto escucha en `:8080`. Endpoints:

- `POST /api/craft` — craftear (body: `user_id`, `grid` de 9 elementos)
- `GET /api/inventory/:user_id` — inventario del usuario
- `GET /api/recipes` — listado de recetas
- `GET /api/items` — catálogo de ítems

## Frontend (SolidStart)

```bash
cd frontend
npm install
npm run dev
```

Abre [http://localhost:3000](http://localhost:3000). Para que la API funcione, el backend debe estar en marcha. Opcional: `VITE_API_URL=http://localhost:8080` si el backend está en otra URL.

### Sonido "pop"

Coloca un archivo `pop.mp3` en `frontend/public/sounds/` para el sonido al recoger un objeto. Si no existe, la app sigue funcionando sin sonido.

## Uso rápido

1. Arrastra ítems desde el **inventario** a la **cuadrícula 3x3**.
2. Pulsa **Craftear**. El backend valida la receta.
3. Si hay coincidencia, el resultado se guarda en tu inventario, se reproduce el sonido y la animación de vibración.
4. Doble clic en un slot de la cuadrícula para vaciarlo.

## Contextos

Las reglas detalladas del proyecto están en la carpeta **contexts** (hermana a este repo): estilo voxel, flujo de crafteo, dependencias permitidas, etc.
