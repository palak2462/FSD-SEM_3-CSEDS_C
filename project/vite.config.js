import react from "@vitejs/plugin-react";
import { defineConfig } from "vite";

// React code is in client/, the ready-to-serve website goes to dist/
export default defineConfig({
  root: "client",
  plugins: [react()],
  build: { outDir: "../dist", emptyOutDir: true, chunkSizeWarningLimit: 900 },
  server: { fs: { allow: [".."] } },
});
