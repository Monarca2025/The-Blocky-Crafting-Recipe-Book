## Guía de prompts para crear *The Blocky Crafting Recipe-Book*

Este archivo recopila, en el **orden recomendado**, los prompts que (en esencia) usaste para construir la app. La idea es que puedas reutilizarlos en otro proyecto o reconstruir este desde cero.

### 1. Definir la visión y los contextos

- **Prompt 1 – Especificación inicial del proyecto**
  > Crea en la carpeta de `contexts` una estructura de archivos de contexto `.md` con las reglas necesarias para crear esta aplicación:  
  > Minecraft: \"The Blocky Crafting Recipe-Book\"  
  > Frontend: SolidStart  
  > Backend: Go (Echo)  
  > BBDD: TiDB  
  > Estilo: Voxel 3D UI (botones bloque, texturas, inventario gris pixelado)  
  > Objetivo, acción de crafteo 3x3 validado en backend, y reto vibe (sonido \"pop\" y vibración de bloque).  
  > Las dependencias deben limitarse a lo solicitado, sin Bootstrap.

### 2. Crear el esqueleto del proyecto

- **Prompt 2 – Crear estructura de repo frontend + backend**
  > Ayúdame con el siguiente paso: crea el proyecto completo `blocky-crafting` con frontend SolidStart, backend Go (Echo) y SQL/TiDB según los contextos `.md`.

- **Prompt 3 – README e instrucciones de ejecución**
  > Añade un `README.md` con los pasos para instalar dependencias, configurar la base de datos (TiDB/MySQL), y ejecutar backend y frontend en mi máquina Windows.

### 3. Backend: API de crafteo e inventario

- **Prompt 4 – Endpoints y lógica de recetas**
  > Implementa en Go/Echo los endpoints `POST /api/craft`, `GET /api/inventory/:user_id`, `GET /api/recipes` e `GET /api/items`, siguiendo las reglas de `02-backend-go-echo.md` y `03-database-tidb.md`.  
  > La validación de recetas debe usar la tabla `recipes` (9 slots) y actualizar `inventory`.

- **Prompt 5 – Esquema SQL y seeds**
  > Crea `schema.sql` para las tablas `items`, `recipes`, `inventory` y un `seed-example.sql` con ítems básicos (Madera, Tablas, Palo) y al menos una receta inicial válida.

### 4. Frontend: SolidStart + flujo de crafteo

- **Prompt 6 – Página principal con cuadrícula 3x3 e inventario**
  > En el frontend SolidStart, crea una página principal con:  
  > - cuadrícula de crafteo 3x3,  
  > - panel de inventario del usuario,  
  > - botón \"Craftear\" que llama a `POST /api/craft`,  
  > - sincronización del inventario con `GET /api/inventory/:user_id`.

- **Prompt 7 – Estilo voxel 3D**
  > Aplica el estilo voxel definido en `04-voxel-ui-style.md`: botones–bloque 3D, inventario gris de bordes pixelados, slots 3x3 coherentes con la UI de Minecraft.

### 5. Interacción: drag & drop y mensajes

- **Prompt 8 – Arrastrar ítems del inventario a la cuadrícula**
  > Implementa drag & drop para:  
  > - arrastrar ítems desde el inventario,  
  > - soltarlos en los slots 3x3,  
  > - poder limpiar slots con doble clic.  
  > Si el drag falla en algún navegador, añade un fallback de clic para colocar el ítem en la primera casilla libre.

- **Prompt 9 – Mensajes de error y éxito**
  > Muestra mensajes claros:  
  > - error si la cuadrícula está vacía o la receta no existe,  
  > - mensaje de éxito con \"+X [nombre] añadido al inventario\" cuando el backend devuelve una receta válida.

### 6. Sonidos y animaciones (Reto Vibe)

- **Prompt 10 – Sonido \"pop\" y vibración de bloque**
  > Añade el sonido clásico de \"pop\" al craftear:  
  > - el sonido debe reproducirse al **soltar un ítem en la cuadrícula**,  
  > - la cuadrícula debe vibrar (animación CSS `block-shake`) cuando una receta es válida,  
  > - usa `/public/sounds/pop.mp3` si existe y un fallback ligero con Web Audio si no.

### 7. Más recetas y datos iniciales

- **Prompt 11 – Más recetas e inventario inicial**
  > Define más recetas en SQL (por ejemplo: Tablas → Palos, Tablas → Mesa de crafteo, Palos → Antorcha) y crea scripts `.ps1` para:  
  > - crear la base de datos,  
  > - añadir semillas (`seed-example.sql`, `mas-recetas.sql`),  
  > - dar inventario inicial al usuario `default-user`.

### 8. Iconos voxel y nombres de ítems

- **Prompt 12 – Sprites voxel por ítem**
  > Sustituye el texto de los ítems por iconos estilo voxel usando SVG en `public/sprites/` (`wood.svg`, `planks.svg`, `stick.svg`, `crafting_table.svg`, `torch.svg`, etc.) y un componente `ItemIcon` que muestre el sprite y la cantidad.

- **Prompt 13 – Nombres de ítems en el inventario**
  > Muestra el nombre del ítem debajo de cada slot en el inventario (fuera del contenedor), manteniendo solo el icono dentro de la cuadrícula.

---

### Cómo reutilizar esta guía

1. Lee primero los contextos de `contexts/` (00–07).
2. Sigue estos prompts en orden (1 → 13), pidiéndole al asistente que ejecute cada uno sobre un proyecto vacío.
3. Ajusta o añade prompts intermedios según lo que necesites (por ejemplo, para depurar instalaciones o adaptar recetas).

