/// <reference types="vite/client" />
// declare var process:NodeJS.Process;
declare module '*.vue' {
    import type { DefineComponent } from 'vue'
    const component: DefineComponent<{}, {}, any>
    export default component
  }