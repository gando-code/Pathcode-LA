# Deploy Notes

## Roc compile step
Run this locally or in CI where Roc is installed:

```bash
roc build --target=wasm32-unknown-unknown main.roc
mv main.wasm la_auto_router.wasm
```

## Deno run
```bash
deno run --allow-net --allow-read main.ts
```

## Deno Deploy
- Keep static assets in `public/`
- Keep `main.ts` at the repo root
- Replace the placeholder `la_auto_router.wasm` with the real compiled artifact
- Push the repo to GitHub and connect it to Deno Deploy
