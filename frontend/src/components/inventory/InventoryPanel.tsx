import type { Accessor } from "solid-js";
import type { InventorySlot } from "~/lib/api";
import { ItemIcon } from "~/components/ui/ItemIcon";

interface InventoryPanelProps {
  inventory: Accessor<InventorySlot[]>;
  onRefresh?: () => void;
  /** Si se pasa, un clic en un ítem lo añade a la primera casilla libre de la cuadrícula */
  onAddToGrid?: (itemId: number) => void;
}

export function InventoryPanel(props: InventoryPanelProps) {
  const inv = props.inventory;

  function handleDragStart(e: DragEvent, itemId: number) {
    const dt = e.dataTransfer;
    if (!dt) return;
    dt.setData("text/plain", String(itemId));
    dt.setData("application/x-item-id", String(itemId));
    dt.effectAllowed = "move";
  }

  return (
    <section class="inventory-panel">
      <h2>Inventario</h2>
      <div class="inventory-slots">
        {(inv() ?? []).map((slot) => (
          <div class="inventory-slot-wrap">
            <div
              class="inventory-slot"
              draggable={true}
              ondragstart={(e) => handleDragStart(e, slot.item_id)}
              onclick={() => props.onAddToGrid?.(slot.item_id)}
              title={`${slot.name} x${slot.quantity} - Arrastra o clic para la cuadrícula`}
            >
              <ItemIcon slug={slot.slug} quantity={slot.quantity} size="slot" />
            </div>
            <span class="inventory-slot-name">{slot.name}</span>
          </div>
        ))}
      </div>
    </section>
  );
}
