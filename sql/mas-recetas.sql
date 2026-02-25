-- Más ítems y recetas exitosas (ejecutar después de schema + seed-example)

-- Nuevos ítems
INSERT INTO items (name, slug, sprite_ref) VALUES
  ('Mesa de crafteo', 'crafting_table', 'crafting_table'),
  ('Antorcha', 'torch', 'torch')
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- Receta: 2 Tablas en columna izquierda (slot 1 y 4) -> 4 Palos
-- Cuadrícula: [Tablas][ vacío][ vacío] / [Tablas][ vacío][ vacío] / [ vacío][ vacío][ vacío]
INSERT INTO recipes (slot_1, slot_2, slot_3, slot_4, slot_5, slot_6, slot_7, slot_8, slot_9, result_item_id, result_quantity)
SELECT 2, NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, id, 4 FROM items WHERE slug = 'stick' LIMIT 1;

-- Receta: 4 Tablas en 2x2 (esquina superior izquierda) -> 1 Mesa de crafteo
INSERT INTO recipes (slot_1, slot_2, slot_3, slot_4, slot_5, slot_6, slot_7, slot_8, slot_9, result_item_id, result_quantity)
SELECT 2, 2, NULL, 2, 2, NULL, NULL, NULL, NULL, id, 1 FROM items WHERE slug = 'crafting_table' LIMIT 1;

-- Receta: 3 Palos en fila superior -> 1 Antorcha
INSERT INTO recipes (slot_1, slot_2, slot_3, slot_4, slot_5, slot_6, slot_7, slot_8, slot_9, result_item_id, result_quantity)
SELECT 3, 3, 3, NULL, NULL, NULL, NULL, NULL, NULL, id, 1 FROM items WHERE slug = 'torch' LIMIT 1;
