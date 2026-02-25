import { createSignal, onMount } from "solid-js";
import { CraftingGrid } from "~/components/crafting/CraftingGrid";
import { InventoryPanel } from "~/components/inventory/InventoryPanel";
import { BlockButton } from "~/components/ui/BlockButton";
import { fetchInventory, craft, type InventorySlot, type CraftResult } from "~/lib/api";

const USER_ID = "default-user";

export default function Home() {
  const [inventory, setInventory] = createSignal<InventorySlot[]>([]);
  const [grid, setGrid] = createSignal<(number | null)[]>(Array(9).fill(null));
  const [crafting, setCrafting] = createSignal(false);
  const [lastCraft, setLastCraft] = createSignal<CraftResult | null>(null);
  const [error, setError] = createSignal<string | null>(null);
  const [shake, setShake] = createSignal(false);

  onMount(() => {
    loadInventory();
  });

  async function loadInventory() {
    try {
      const data = await fetchInventory(USER_ID);
      setInventory(data);
      setError(null);
    } catch (e) {
      const msg = e instanceof Error ? e.message : "Error al cargar inventario";
      setError(msg);
      console.error("API inventario:", e);
    }
  }

  async function handleCraft() {
    if (crafting()) return; // Evitar doble clic
    setError(null);
    setLastCraft(null);
    const g = grid();
    const gridApi = g.map((id) => (id === null ? null : id)) as (number | null)[];
    const hasAny = gridApi.some((x) => x !== null);
    if (!hasAny) {
      setError("Coloca materiales en la cuadrícula");
      return;
    }
    setCrafting(true);
    try {
      const res = await craft(USER_ID, gridApi);
      setLastCraft(res);
      setInventory(res.inventory ?? []);
      setGrid(Array(9).fill(null));
      setShake(true);
      setTimeout(() => setShake(false), 400);
    } catch (e) {
      setError(e instanceof Error ? e.message : "Receta no válida");
    } finally {
      setCrafting(false);
    }
  }

  function handleLimpiar() {
    setGrid(Array(9).fill(null));
    setLastCraft(null);
    setError(null);
    loadInventory();
  }

  function addToGrid(itemId: number) {
    const g = grid();
    const idx = g.findIndex((v) => v === null);
    if (idx === -1) return;
    setGrid((prev) => {
      const next = [...prev];
      next[idx] = itemId;
      return next;
    });
  }

  function playPopSound() {
    try {
      const audio = new Audio("/sounds/pop.mp3");
      audio.volume = 0.6;
      audio.play().catch(() => playPopFallback());
    } catch {
      playPopFallback();
    }
  }

  /** Sonido "pop" al recoger (fallback si no existe /sounds/pop.mp3) */
  function playPopFallback() {
    try {
      const Ctx = window.AudioContext || (window as Window & { webkitAudioContext?: typeof AudioContext }).webkitAudioContext;
      if (!Ctx) return;
      const ctx = new Ctx();
      const t = ctx.currentTime;
      const osc = ctx.createOscillator();
      const gain = ctx.createGain();
      osc.connect(gain);
      gain.connect(ctx.destination);
      osc.type = "sine";
      osc.frequency.setValueAtTime(600, t);
      osc.frequency.exponentialRampToValueAtTime(150, t + 0.06);
      gain.gain.setValueAtTime(0.2, t);
      gain.gain.exponentialRampToValueAtTime(0.001, t + 0.06);
      osc.start(t);
      osc.stop(t + 0.07);
    } catch {}
  }

  return (
    <div class="page voxel-bg">
      <header class="voxel-header">
        <h1 class="voxel-title">The Blocky Crafting Recipe-Book</h1>
      </header>

      <main class="craft-layout">
        <section class="craft-area">
          <CraftingGrid
            grid={grid}
            setGrid={setGrid}
            inventory={inventory}
            class={shake() ? "craft-result-shake" : ""}
            onItemDropped={playPopSound}
          />
          <div class="craft-buttons">
            <BlockButton onclick={handleCraft}>
              {crafting() ? "Crafteando..." : "Craftear"}
            </BlockButton>
            <BlockButton onclick={handleLimpiar}>Limpiar</BlockButton>
          </div>
          {lastCraft()?.result_item && (
            <div class="craft-success-box" role="alert">
              <p class="craft-success-title">¡Crafteo exitoso!</p>
              <p class="craft-success">
                +{lastCraft()!.result_item!.quantity} {lastCraft()!.result_item!.name} añadido al inventario
              </p>
            </div>
          )}
          {error() && <p class="craft-error">{error()}</p>}
        </section>

        <InventoryPanel inventory={inventory} onRefresh={loadInventory} onAddToGrid={addToGrid} />
      </main>
    </div>
  );
}
