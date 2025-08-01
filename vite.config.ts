import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

// https://vitejs.dev/config/
export default defineConfig({
  plugins: [react()],
  server: {
    host: '127.0.0.1', // or '0.0.0.0' for all interfaces
    port: 5173,         // default Vite port
    strictPort: false,  // allow fallback to other ports if taken
    open: true,         // auto-open browser
  },
});
