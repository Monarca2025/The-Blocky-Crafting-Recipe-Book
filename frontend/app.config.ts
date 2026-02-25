import { defineConfig } from "@solidjs/start/config";
import tsconfig from "./tsconfig.json";

export default defineConfig({
  ssr: false, // evita Hydration Mismatch; la app se renderiza solo en el cliente
  vite: {
    resolve: {
      alias: {
        "~": new URL("./src", import.meta.url).pathname,
      },
    },
  },
});
