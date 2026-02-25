# Cómo jugar – The Blocky Crafting Recipe-Book

## Si no tienes ítems en el inventario

1. Abre **PowerShell** (menú Inicio → escribe "PowerShell" → Enter).
2. Ejecuta estos dos comandos (copia y pega):

```powershell
cd "c:\Users\elizabeth.orrego\Desktop\Minecraft\blocky-crafting"
.\dar-inventario-inicial.ps1
```

3. Si pide contraseña de MySQL, escribe la contraseña de `root` y Enter.
4. **Recarga la página** del juego en el navegador (F5).

Deberías ver **Madera x10** y **Palo x5** en el inventario.

---

## Cómo jugar

1. **Abre la app** en el navegador: http://localhost:3000 (con backend y frontend en marcha).

2. **Inventario** (derecha): ahí ves tus ítems (Madera, Tablas, Palo, etc.). Si está vacío, ejecuta el script de arriba.

3. **Cuadrícula 3×3** (izquierda): es la mesa de crafteo.
   - **Arrastra** un ítem desde el inventario y **suéltalo** en una casilla.
   - Para la receta de ejemplo: pon **1 Madera en el centro** (la casilla del medio).

4. **Craftear**: pulsa el botón **Craftear**.
   - Si la receta es válida, el backend te da el resultado y lo suma al inventario (y suena el “pop” si tienes el sonido).
   - La cuadrícula se vacía y puedes volver a craftear.

5. **Quitar de la cuadrícula**: **doble clic** en una casilla para vaciarla.

---

## Recetas (tras ejecutar crear-bd + mas-recetas)

| Receta | Cuadrícula (3×3) | Resultado |
|--------|------------------|-----------|
| **Madera → Tablas** | 1 Madera en el **centro** (demás vacías) | 4 Tablas |
| **Tablas → Palos** | 2 Tablas en la **columna izquierda** (casillas 1 y 4) | 4 Palos |
| **Tablas → Mesa** | 4 Tablas en el **2×2 superior izquierdo** (casillas 1,2,4,5) | 1 Mesa de crafteo |
| **Palos → Antorcha** | 3 Palos en la **fila superior** (casillas 1,2,3) | 1 Antorcha |

Para tener las 4 recetas, ejecuta una vez: `.\anadir-mas-recetas.ps1` (después de crear-bd.ps1 y seed).

---

## Resumen

| Acción              | Cómo                          |
|---------------------|--------------------------------|
| Dar materiales al usuario | Ejecutar `inventario-inicial.sql` |
| Poner ítem en la mesa     | Arrastrar desde inventario a una casilla |
| Craftear                 | Botón **Craftear**             |
| Quitar de una casilla    | Doble clic en la casilla       |
