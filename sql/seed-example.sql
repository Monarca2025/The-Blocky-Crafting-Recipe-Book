-- Datos de ejemplo: ítems y una receta simple
-- Ajustar IDs según tu esquema

INSERT INTO items (name, slug, sprite_ref) VALUES
  ('Madera', 'wood', 'wood'),
  ('Tablas', 'planks', 'planks'),
  ('Palo', 'stick', 'stick')
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- Receta: 4 tablas desde 1 bloque de madera (slot_5 = madera -> result = tablas x4)
INSERT INTO recipes (slot_1, slot_2, slot_3, slot_4, slot_5, slot_6, slot_7, slot_8, slot_9, result_item_id, result_quantity)
VALUES (NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 2, 4);
