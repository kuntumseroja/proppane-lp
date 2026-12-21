# proppane-lp

Marketing landing page for **Proppane** (quiet WhatsApp money/lead capture).

This repo is **LP only**. The WhatsApp capture runtime lives in a separate project: [proppane-udu](https://github.com/kuntumseroja/proppane-udu).

## Run

```bash
pnpm install
pnpm dev    # http://localhost:3010
pnpm build  # static export to out/
```

Optional: set `NEXT_PUBLIC_WA_PILOT` to your WhatsApp pilot number (digits with country code, no `+`).

## Deploy

Static export (`output: "export"`). Host `out/` on any static host (Vercel, Cloudflare Pages, Netlify, S3, …).

## iOS owner UI

Native SwiftUI panel in `ios/` (Liquid Glass chrome, crystal background). Git remote for this repo is GitHub only:

```bash
git remote set-url origin https://github.com/kuntumseroja/proppane-lp.git
cd ios
xcodegen generate
open Proppane.xcodeproj
```
