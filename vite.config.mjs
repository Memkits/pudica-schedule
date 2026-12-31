import { defineConfig } from "vite";
import { respoCssPlugin } from "./.calcit/modules/respo.calcit/vite-plugin-respo-css.mjs";

export default defineConfig({
  base: process.env.VITE_BASE_URL ?? "./",
  plugins: [respoCssPlugin()],
  build: {
    sourcemap: true,
  },
});
