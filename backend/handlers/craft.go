package handlers

import (
	"blocky-crafting/backend/store"
	"net/http"

	"github.com/labstack/echo/v4"
)

// CraftRequest es el cuerpo de POST /api/craft
type CraftRequest struct {
	UserID string  `json:"user_id"`
	Grid   [9]*int `json:"grid"` // 9 slots en orden fila-major
}

// CraftResponse éxito
type CraftResponse struct {
	Success    bool              `json:"success"`
	ResultItem *ResultItem       `json:"result_item,omitempty"`
	Inventory  []store.InventorySlot `json:"inventory,omitempty"`
}

type ResultItem struct {
	ID       int    `json:"id"`
	Name     string `json:"name"`
	Slug     string `json:"slug"`
	Quantity int    `json:"quantity"`
}

// CraftResponseError en caso de receta no válida
type CraftResponseError struct {
	Success bool   `json:"success"`
	Error   string `json:"error"`
}

func (h *Handler) Craft(c echo.Context) error {
	var req CraftRequest
	if err := c.Bind(&req); err != nil {
		return c.JSON(http.StatusBadRequest, CraftResponseError{Success: false, Error: "invalid body"})
	}
	if req.UserID == "" {
		return c.JSON(http.StatusBadRequest, CraftResponseError{Success: false, Error: "user_id required"})
	}

	resultID, resultQty, ok, err := h.store.MatchRecipe(req.Grid)
	if err != nil {
		return c.JSON(http.StatusInternalServerError, CraftResponseError{Success: false, Error: err.Error()})
	}
	if !ok {
		return c.JSON(http.StatusBadRequest, CraftResponseError{Success: false, Error: "no matching recipe"})
	}

	if err := h.store.AddToInventory(req.UserID, resultID, resultQty); err != nil {
		return c.JSON(http.StatusInternalServerError, CraftResponseError{Success: false, Error: err.Error()})
	}

	inv, err := h.store.GetInventory(req.UserID)
	if err != nil {
		return c.JSON(http.StatusInternalServerError, CraftResponseError{Success: false, Error: err.Error()})
	}

	// Nombre del ítem resultante (desde items)
	items, _ := h.store.ListItems()
	var name, slug string
	for _, it := range items {
		if it.ID == resultID {
			name, slug = it.Name, it.Slug
			break
		}
	}

	return c.JSON(http.StatusOK, CraftResponse{
		Success: true,
		ResultItem: &ResultItem{
			ID: resultID, Name: name, Slug: slug, Quantity: resultQty,
		},
		Inventory: inv,
	})
}
