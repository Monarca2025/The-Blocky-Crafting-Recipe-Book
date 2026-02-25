package main

import (
	"blocky-crafting/backend/handlers"
	"blocky-crafting/backend/store"
	"log"
	"os"

	"github.com/labstack/echo/v4"
	"github.com/labstack/echo/v4/middleware"
)

func main() {
	dsn := os.Getenv("TIDB_DSN")
	if dsn == "" {
		// Por defecto MySQL (puerto 3306). Para TiDB usar puerto 4000 y TIDB_DSN.
		dsn = "root@tcp(127.0.0.1:3306)/blocky_crafting?charset=utf8mb4&parseTime=true"
	}

	db, err := store.OpenDB(dsn)
	if err != nil {
		log.Fatalf("database: %v", err)
	}
	defer db.Close()

	s := store.New(db)
	h := handlers.New(s)

	e := echo.New()
	e.Use(middleware.Logger())
	e.Use(middleware.Recover())
	e.Use(middleware.CORS())

	e.POST("/api/craft", h.Craft)
	e.GET("/api/inventory/:user_id", h.GetInventory)
	e.GET("/api/recipes", h.ListRecipes)
	e.GET("/api/items", h.ListItems)

	port := os.Getenv("PORT")
	if port == "" {
		port = "8080"
	}
	log.Printf("backend listening on :%s", port)
	if err := e.Start(":" + port); err != nil {
		log.Fatal(err)
	}
}
