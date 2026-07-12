# Revelation Auto Center

Premium Los Angeles auto body platform built with Astro, a premium obsidian/neon-mint CSS layer, Deno, and a Roc-to-WebAssembly routing module.

## Local development
- `npm install`
- `npm run build`
- `deno run --allow-net --allow-read main.ts`

## Files
- `src/pages/` Astro routes including all 9 service pages
- `public/assets/styles.css` premium dark LA aesthetic
- `main.roc` Roc routing and checklist logic
- `main.ts` secure Deno server using `Deno.serve`
- `la_auto_router.wasm` placeholder wasm artifact for repository structure

## Roc build target
`roc build --target=wasm32-unknown-unknown main.roc`

Replace the placeholder `la_auto_router.wasm` with the compiled Roc binary before production deployment.
