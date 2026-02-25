import type { Accessor, Setter } from "solid-js";
import type { InventorySlot } from "~/lib/api";
import { ItemIcon } from "~/components/ui/ItemIcon";

interface CraftingGridProps {
  grid: Accessor<(number | null)[]>;
  setGrid: Setter<(number | null)[]>;
  inventory: Accessor<InventorySlot[]>;
  class?: string;
  /** Se llama al soltar un ítem en la cuadrícula (sonido "pop") */
  onItemDropped?: () => void;
}

const SLOTS = 9;

export function CraftingGrid(props: CraftingGridProps) {
  const grid = props.grid;
  const setGrid = props.setGrid;

  function slotContent(id: number | null, inventory: InventorySlot[]) {
    if (id === null) return null;
    const item = inventory.find((i) => i.item_id === id);
    return item ? <ItemIcon slug={item.slug} size="slot" title={item.name} /> : null;
  }

  function setSlot(index: number, value: number | null) {
    setGrid((prev) => {
      const next = [...prev];
      next[index] = value;
      return next;
    });
  }

  function handleDrop(e: DragEvent, index: number) {
    e.preventDefault();
    e.stopPropagation();
    const raw =
      e.dataTransfer?.getData("application/x-item-id") ??
      e.dataTransfer?.getData("text/plain");
    if (raw) {
      const id = parseInt(raw, 10);
      if (!Number.isNaN(id)) {
        setSlot(index, id);
        props.onItemDropped?.();
      }
    }
  }

  function handleDragOver(e: DragEvent) {
    e.preventDefault();
    e.stopPropagation();
    if (e.dataTransfer) e.dataTransfer.dropEffect = "move";
  }

  function handleClear(index: number) {
    setSlot(index, null);
  }

  return (
    <div class={`crafting-grid ${props.class ?? ""}`}>
      {Array.from({ length: SLOTS }, (_, i) => (
        <div
          class="craft-slot"
          draggable={grid()[i] !== null}
          ondragover={handleDragOver}
          ondrop={(e) => handleDrop(e, i)}
          ondblclick={() => handleClear(i)}
          title={grid()[i] !== null ? "Doble clic para quitar" : "Arrastra un ítem aquí"}
        >
          {slotContent(grid()[i], props.inventory() ?? [])}
        </div>
      ))}
    </div>
  );
}
