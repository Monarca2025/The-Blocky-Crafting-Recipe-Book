package store

import (
	"database/sql"
	"encoding/json"
)

// GridRow representa una fila de la cuadrícula 3x3 (3 slots).
type GridRow [3]*int

// RecipeGrid son 9 slots en orden fila-major (slot_1..slot_9).
type RecipeGrid [9]*int

func (g RecipeGrid) MarshalJSON() ([]byte, error) {
	return json.Marshal([9]*int(g))
}

// MatchRecipe busca una receta cuya matriz coincida con grid (9 elementos).
// Devuelve result_item_id, result_quantity y true si hay match.
func (s *Store) MatchRecipe(grid [9]*int) (resultItemID, resultQty int, ok bool, err error) {
	row := s.db.QueryRow(`
		SELECT result_item_id, result_quantity FROM recipes
		WHERE (slot_1 <=> ?) AND (slot_2 <=> ?) AND (slot_3 <=> ?)
		  AND (slot_4 <=> ?) AND (slot_5 <=> ?) AND (slot_6 <=> ?)
		  AND (slot_7 <=> ?) AND (slot_8 <=> ?) AND (slot_9 <=> ?)
		LIMIT 1
	`,
		grid[0], grid[1], grid[2], grid[3], grid[4], grid[5], grid[6], grid[7], grid[8],
	)
	err = row.Scan(&resultItemID, &resultQty)
	if err == sql.ErrNoRows {
		return 0, 0, false, nil
	}
	if err != nil {
		return 0, 0, false, err
	}
	return resultItemID, resultQty, true, nil
}

// AddToInventory suma quantity al ítem itemID del usuario userID (insert o update).
func (s *Store) AddToInventory(userID string, itemID, quantity int) error {
	_, err := s.db.Exec(`
		INSERT INTO inventory (user_id, item_id, quantity) VALUES (?, ?, ?)
		ON DUPLICATE KEY UPDATE quantity = quantity + ?
	`, userID, itemID, quantity, quantity)
	return err
}

// GetInventory devuelve todos los ítems del usuario con nombre.
func (s *Store) GetInventory(userID string) ([]InventorySlot, error) {
	rows, err := s.db.Query(`
		SELECT i.id, i.name, i.slug, inv.quantity
		FROM inventory inv
		JOIN items i ON i.id = inv.item_id
		WHERE inv.user_id = ?
		ORDER BY i.name
	`, userID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	var out []InventorySlot
	for rows.Next() {
		var slot InventorySlot
		if err := rows.Scan(&slot.ItemID, &slot.Name, &slot.Slug, &slot.Quantity); err != nil {
			return nil, err
		}
		out = append(out, slot)
	}
	return out, rows.Err()
}

// InventorySlot es un ítem en el inventario con nombre.
type InventorySlot struct {
	ItemID   int    `json:"item_id"`
	Name     string `json:"name"`
	Slug     string `json:"slug"`
	Quantity int    `json:"quantity"`
}

// ListRecipes devuelve todas las recetas (para el libro). Simplificado: id, result_item_id, result_quantity.
func (s *Store) ListRecipes() ([]RecipeRow, error) {
	rows, err := s.db.Query(`
		SELECT id, slot_1, slot_2, slot_3, slot_4, slot_5, slot_6, slot_7, slot_8, slot_9, result_item_id, result_quantity
		FROM recipes
	`)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	var out []RecipeRow
	for rows.Next() {
		var r RecipeRow
		err := rows.Scan(&r.ID, &r.Slot1, &r.Slot2, &r.Slot3, &r.Slot4, &r.Slot5, &r.Slot6, &r.Slot7, &r.Slot8, &r.Slot9, &r.ResultItemID, &r.ResultQuantity)
		if err != nil {
			return nil, err
		}
		out = append(out, r)
	}
	return out, rows.Err()
}

type RecipeRow struct {
	ID             int   `json:"id"`
	Slot1, Slot2, Slot3, Slot4, Slot5, Slot6, Slot7, Slot8, Slot9 *int `json:"-"`
	ResultItemID   int   `json:"result_item_id"`
	ResultQuantity int   `json:"result_quantity"`
}

// ListItems devuelve el catálogo de ítems.
func (s *Store) ListItems() ([]Item, error) {
	rows, err := s.db.Query(`SELECT id, name, slug, sprite_ref FROM items ORDER BY name`)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	var out []Item
	for rows.Next() {
		var i Item
		if err := rows.Scan(&i.ID, &i.Name, &i.Slug, &i.SpriteRef); err != nil {
			return nil, err
		}
		out = append(out, i)
	}
	return out, rows.Err()
}

type Item struct {
	ID        int     `json:"id"`
	Name      string  `json:"name"`
	Slug      string  `json:"slug"`
	SpriteRef *string `json:"sprite_ref,omitempty"`
}
