/**
 * Icono de ítem en estilo voxel (sprite por slug).
 * Usa imágenes en /sprites/{slug}.svg; si no existe, fallback a default.svg.
 */
interface ItemIconProps {
  slug: string;
  quantity?: number;
  size?: "slot" | "small";
  title?: string;
}

export function ItemIcon(props: ItemIconProps) {
  const slug = props.slug || "default";
  const src = `/sprites/${slug}.svg`;
  const sizeClass = props.size === "small" ? "item-icon--small" : "item-icon--slot";

  return (
    <span class={`item-icon ${sizeClass}`} title={props.title ?? ""}>
      <img
        src={src}
        alt=""
        class="item-icon__img"
        loading="lazy"
        onError={(e) => {
          const el = e.currentTarget;
          if (el.src !== "/sprites/default.svg") el.src = "/sprites/default.svg";
        }}
      />
      {props.quantity != null && props.quantity >= 1 && (
        <span class="item-icon__qty">{props.quantity}</span>
      )}
    </span>
  );
}
