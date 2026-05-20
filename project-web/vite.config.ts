import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'
import { resolve } from 'path'
// https://vitejs.dev/config/
export default defineConfig({
  plugins: [vue()],
  server:{
    host: '0.0.0.0',
    port: 8081,
    hmr: true,
    open: true,
    proxy: {
      '/api': {
        target: 'http://localhost:8089/',
        changeOrigin: true,
      },
      '/upload': {
        target: 'http://localhost:8089/',
        changeOrigin: true,
      }
    }
  },
  resolve: {
    alias: [
      {
        find: '@',
        replacement: resolve(__dirname, 'src')
      }
    ]
  },
  define: {
    'process.env': {
      'BASE_API_IMG': "http://localhost:8089",
      'BASE_API': "http://localhost:8089"
    }
  },
})
