-- Dar al usuario por defecto materiales para probar (ejecutar una vez)
-- Usuario: default-user (el que usa el frontend)

INSERT INTO inventory (user_id, item_id, quantity) VALUES
  ('default-user', 1, 10),
  ('default-user', 2, 4),
  ('default-user', 3, 6)
ON DUPLICATE KEY UPDATE quantity = quantity + VALUES(quantity);
