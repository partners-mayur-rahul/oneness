# Oneness — Pancha Deepam Theme

A custom Shopify Online Store 2.0 theme for **Oneness Pancha Deepam Prayer Oil**.
Built in the Sacred & Premium design language: deep maroon, diya-gold accents, ivory backgrounds, Cormorant Garamond display + Inter body.

---

## 1. What's in this folder

```
website builder/
├── assets/
│   ├── base.css          ← all global + section styles (theme tokens via CSS vars)
│   └── theme.js          ← reveal-on-scroll, header shadow, shared utilities
├── config/
│   ├── settings_schema.json
│   └── settings_data.json
├── layout/
│   └── theme.liquid      ← base HTML shell, font preconnect, header/footer
├── locales/
│   └── en.default.json
├── sections/
│   ├── header.liquid
│   ├── footer.liquid
│   ├── hero-video-banner.liquid
│   ├── health-benefits-split.liquid
│   ├── ingredients-showcase.liquid
│   ├── spiritual-guide-accordion.liquid
│   ├── main-product.liquid
│   ├── main-page.liquid
│   └── main-cart.liquid
├── snippets/
└── templates/
    ├── index.json        ← homepage (hero → split → ingredients → guide)
    ├── product.json      ← product page (main → ingredients → guide)
    ├── page.json
    └── cart.json
```

All four custom sections you asked for are dynamic (Online Store 2.0) — every piece of copy, every CTA link, every ingredient block is editable from the Shopify theme editor without touching code.

---

## 2. Environment setup (one-time)

### 2.1 Install the Shopify CLI

The CLI is the official tool for theme dev. On macOS:

```bash
# requires Node 18+
brew tap shopify/shopify
brew install shopify-cli
shopify version
```

Alternative (works everywhere Node runs):

```bash
npm install -g @shopify/cli @shopify/theme
```

### 2.2 Log into your store

```bash
cd "/Users/admin/Documents/Claude/Projects/website builder"
shopify auth login --store your-store-name.myshopify.com
```

A browser tab opens — approve, and the CLI stores a token locally.

---

## 3. Preview the theme locally

From inside this folder:

```bash
shopify theme dev --store your-store-name.myshopify.com
```

This:
- uploads the theme as a hidden **development theme** on your store
- opens `http://127.0.0.1:9292` with hot-reload
- live-syncs any file you edit locally

Open the Shopify URL it prints (look for `/?preview_theme_id=...`) — that's the version your collaborators can see too.

> **Tip:** add `--theme-editor-sync` to also pull theme-editor changes back down to your local files.

---

## 4. Push to your live store

You have two options.

### Option A — push as a new unpublished theme (safest)

```bash
shopify theme push --unpublished --json
```

This creates a new theme in **Online Store → Themes** that you can preview, then publish from the admin UI when you're ready.

### Option B — push directly to live (only after you're confident)

```bash
shopify theme push --live
```

To pull production changes back down (e.g. someone edited copy in the admin):

```bash
shopify theme pull --live
```

---

## 5. Product setup checklist

The theme expects one product configured roughly like this:

| Field | Value |
|---|---|
| Title | Oneness Pancha Deepam Prayer Oil |
| Vendor | Oneness |
| Option 1 name | **Size** |
| Option 1 values | `200ml`, `500ml`, `1 Litre`, `5 Litre` |
| Variants | One per size, each with its own price + inventory |
| Featured image | bottle hero (1200×1200+) |
| Media | 3–5 lifestyle / detail shots |
| Description | rich text — appears under the trust strip |

The volume selector reads `product.options_with_values | first`, so as long as the first option is your size variant, the picker will populate automatically — even if you rename it later.

---

## 6. Theme editor — what to customize after install

Open **Online Store → Themes → Customize**:

1. **Hero Video Banner**
   - Upload your background video (Shopify-hosted MP4 recommended) or paste a video URL
   - Set the fallback poster image (used on mobile data savers + while video loads)
   - Verify the CTA link points to `/products/oneness-pancha-deepam-prayer-oil`

2. **Health Benefits Split**
   - Five default points on each side — edit / add / remove as blocks

3. **Ingredients Showcase**
   - Five default ingredients pre-filled (Ghee, Coconut, Castor, Gingelly, Mahua) with inline SVG art
   - Swap each SVG for a real photo using the "Custom image" picker on the block
   - Auto-rotate toggle is on by default; turn off for full manual control

4. **Spiritual Guide Accordion**
   - Five default FAQ items pre-filled, including the East/West/North/South grid and the wick-type grid
   - Use the "Show 4-card grid below answer" toggle on any block to enable the grid layout

5. **Product page**
   - Toggle "Show pre-book toggle" off if you don't want to offer pre-orders
   - Pre-book selection is saved as a line-item property — search for orders by it in admin

---

## 7. How the pre-book / subscription UI works

The two-option toggle on the product page uses Shopify's built-in **line-item properties**:

```
properties[Purchase option] = "One-time"   ← default
properties[Purchase option] = "Pre-book — early access batch"  ← when selected
```

This means:
- No app is required to ship today — orders just carry the property.
- You can filter orders in Admin → Orders by the `Purchase option` property to fulfill batches separately.
- When you're ready for true subscriptions, connect Shopify Subscriptions / Recharge / Seal — the UI is already there; you'll just swap the radio inputs for a selling-plan ID. Look for the `purchase-options` block in `sections/main-product.liquid`.

---

## 8. Accessibility & performance notes built in

- All sections use semantic landmarks (`<section aria-labelledby>`, `<header>`, `<main>`, `<footer>`).
- Ingredients tablist follows the WAI-ARIA tabs pattern — arrow keys, Home/End all work.
- Accordion uses native `<details>/<summary>` — works with JS disabled.
- `prefers-reduced-motion` is honored everywhere (hero video pauses, animations shorten).
- Fonts preconnected; main JS is `defer`; CSS is a single bundle for one-RTT load.
- Images use `image_tag` with responsive `widths` and `sizes` so Shopify serves the right size.

---

## 9. Troubleshooting

| Symptom | Fix |
|---|---|
| `shopify theme dev` says "no theme files" | Make sure you're inside the theme folder (the one with `layout/`, `templates/`, etc.) — not the parent. |
| Ingredients don't switch on click | Open DevTools → console. If you see a script error, check that the theme is uploaded fully (no half-pushed state). |
| Variant prices don't update | Confirm Option 1 name is *exactly* "Size" or `product.options_with_values` will pick the wrong option. |
| Hero video is huge / slow | Compress to <8 MB H.264 MP4, 1920×1080, max 30fps. Use HandBrake's "Web Optimized" preset. |
| Pre-book toggle doesn't show | Theme editor → Product page → Section settings → toggle "Show pre-book toggle". |

---

## 10. Next steps you might want

- Add a **collection page template** (`templates/collection.json`) — easy follow-on.
- Add a **schema.org Product JSON-LD** snippet for richer Google results — drop into `theme.liquid` head.
- Wire up a real subscription app (Recharge / Seal) — swap radio inputs for selling-plan IDs in `main-product.liquid`.
- Add an Instagram-style **lifestyle grid** section before the footer.

Ping me with the photos / video and I'll wire them in.
