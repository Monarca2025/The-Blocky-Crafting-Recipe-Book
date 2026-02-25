const API_BASE = import.meta.env.VITE_API_URL || "http://localhost:8080";

export interface InventorySlot {
  item_id: number;
  name: string;
  slug: string;
  quantity: number;
}

export interface CraftRequest {
  user_id: string;
  grid: (number | null)[];
}

export interface ResultItem {
  id: number;
  name: string;
  slug: string;
  quantity: number;
}

export interface CraftResult {
  success: boolean;
  result_item?: ResultItem;
  inventory?: InventorySlot[];
  error?: string;
}

export async function fetchInventory(userId: string): Promise<InventorySlot[]> {
  const res = await fetch(`${API_BASE}/api/inventory/${encodeURIComponent(userId)}`);
  if (!res.ok) throw new Error("Error al cargar inventario");
  return res.json();
}

export async function craft(userId: string, grid: (number | null)[]): Promise<CraftResult> {
  const gridApi = grid.map((id) => id);
  const res = await fetch(`${API_BASE}/api/craft`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ user_id: userId, grid: gridApi }),
  });
  const data = await res.json();
  if (!res.ok) throw new Error(data.error || "Error al craftear");
  return data;
}

export async function fetchRecipes(): Promise<unknown[]> {
  const res = await fetch(`${API_BASE}/api/recipes`);
  if (!res.ok) throw new Error("Error al cargar recetas");
  return res.json();
}

export async function fetchItems(): Promise<{ id: number; name: string; slug: string }[]> {
  const res = await fetch(`${API_BASE}/api/items`);
  if (!res.ok) throw new Error("Error al cargar ítems");
  return res.json();
}
