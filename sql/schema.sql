-- Esquema TiDB para The Blocky Crafting Recipe-Book
-- Ejecutar contra tu instancia TiDB (compatible MySQL)

CREATE TABLE IF NOT EXISTS items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(64) NOT NULL,
  slug VARCHAR(64) NOT NULL UNIQUE,
  sprite_ref VARCHAR(128) DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS recipes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  slot_1 INT NULL,
  slot_2 INT NULL,
  slot_3 INT NULL,
  slot_4 INT NULL,
  slot_5 INT NULL,
  slot_6 INT NULL,
  slot_7 INT NULL,
  slot_8 INT NULL,
  slot_9 INT NULL,
  result_item_id INT NOT NULL,
  result_quantity INT NOT NULL DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (result_item_id) REFERENCES items(id),
  FOREIGN KEY (slot_1) REFERENCES items(id),
  FOREIGN KEY (slot_2) REFERENCES items(id),
  FOREIGN KEY (slot_3) REFERENCES items(id),
  FOREIGN KEY (slot_4) REFERENCES items(id),
  FOREIGN KEY (slot_5) REFERENCES items(id),
  FOREIGN KEY (slot_6) REFERENCES items(id),
  FOREIGN KEY (slot_7) REFERENCES items(id),
  FOREIGN KEY (slot_8) REFERENCES items(id),
  FOREIGN KEY (slot_9) REFERENCES items(id)
);

-- user_id como string (UUID o ID externo) para no depender de tabla users
CREATE TABLE IF NOT EXISTS inventory (
  user_id VARCHAR(64) NOT NULL,
  item_id INT NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, item_id),
  FOREIGN KEY (item_id) REFERENCES items(id)
);

-- Índices para búsqueda de recetas por matriz (opcional, según rendimiento)
-- CREATE INDEX idx_recipes_grid ON recipes(slot_1, slot_2, slot_3, slot_4, slot_5, slot_6, slot_7, slot_8, slot_9);
