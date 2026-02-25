import type { JSX } from "solid-js";

interface BlockButtonProps {
  children?: JSX.Element;
  onclick?: () => void;
  disabled?: boolean;
  type?: "button" | "submit";
}

export function BlockButton(props: BlockButtonProps) {
  return (
    <button
      type={props.type ?? "button"}
      class="block-btn"
      onclick={props.onclick}
      disabled={props.disabled}
    >
      {props.children}
    </button>
  );
}
