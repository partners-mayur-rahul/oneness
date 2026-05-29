# Shopify Setup Guide — Oneness Pancha Deepam Theme

Complete step-by-step setup for your **new Shopify store** using this custom theme.

---

## 1. Prerequisites

- A new Shopify account (Partner test store or paid store) — already done ✅
- Node.js 18+ installed (`node -v`)
- Shopify CLI installed:
  ```bash
  npm install -g @shopify/cli @shopify/theme
  ```

Verify:
```bash
shopify version
```

---

## 2. Connect this theme to your new store

From the project root (`/Users/admin/Desktop/Mayur/website builder`):

```bash
shopify theme dev --store=YOUR-STORE.myshopify.com
```

- It will open a browser to log you in.
- A live preview at `http://127.0.0.1:9292` will hot-reload as you edit.
- Press `Ctrl+C` to stop.

To **upload** the theme to your store (as an unpublished theme):

```bash
shopify theme push --store=YOUR-STORE.myshopify.com --unpublished --theme="Oneness Pancha Deepam"
```

Then in Shopify Admin → **Online Store → Themes** → publish it when ready.

---

## 3. Create the product (Pancha Deepam Prayer Oil)

In **Shopify Admin → Products → Add product**:

### Basic info
| Field | Value |
|---|---|
| **Title** | `Oneness Pancha Deepam Prayer Oil` |
| **Vendor** | `Oneness` |
| **Description** | Pre-book now. Orders will start shipping from 10th June 2026.<br><br>Soot-free sacred lamp oil for daily worship and auspicious lamp lighting. Crafted for devotees who want a clean, traditional, and spiritually meaningful way to light their lamps at home or in the temple. Each variant is inspired by a revered oil tradition associated with peace, prosperity, protection, health, devotion, and radiance. |
| **Status** | Active |
| **Product type** | Prayer Oil |
| **Tags** | `pancha-deepam, prayer-oil, pooja, prebook` |

### Media
Upload your product images (the bottle photos from your `nas.com` listing). Set the front-of-bottle image as featured.

### Pricing & variants
Scroll to **Variants** and add **one option** named exactly `Size` with these values:

| Option value | Price | Compare-at price (optional) | SKU |
|---|---|---|---|
| `200 ml` | `160` | — | OPD-200 |
| `500 ml` | `290` | — | OPD-500 |
| `1 Litre` | `550` | — | OPD-1L |
| `5 Litre` | `2500` | — | OPD-5L |

> The theme automatically reads the first option as the size selector.  
> Variant names must match exactly (`200 ml`, `500 ml`, `1 Litre`, `5 Litre`).

### Inventory & shipping
- **Track quantity** ON — set stock per variant.
- **Weight** — fill in (e.g. 200 ml → 0.22 kg).
- **Continue selling when out of stock** ON for pre-book.

---

## 4. Create the navigation menu

**Online Store → Navigation → Main menu** — add these items:

| Title | Link |
|---|---|
| Shop | All products (or your collection) |
| Five Holy Oils | `/products/oneness-pancha-deepam-prayer-oil#ingredients` |
| Spiritual Guide | `/products/oneness-pancha-deepam-prayer-oil#guide` |
| Our Story | `/pages/about` (create the page first) |

Save. The header pulls from this menu automatically.

---

## 5. Footer setup

**Online Store → Themes → Customize → Footer section**:

- **Tagline**: `Soot-free, sacred lamp oil crafted from the five holy oils — for a clean flame and a clear home.`
- **Facebook URL**: `https://www.facebook.com/OnenessIncense/`
- **Instagram URL**: `https://www.instagram.com/oneness.oil`

### Footer link columns
Create two link lists in **Navigation**:

**Footer — Shop**
- Pancha Deepam Oil → `/products/oneness-pancha-deepam-prayer-oil`
- Gift sets → `/collections/gift-sets`
- Bundles → `/collections/bundles`

**Footer — Learn**
- Spiritual Guide → `#guide`
- Five Holy Oils → `#ingredients`
- Our Story → `/pages/about`

Then in the footer customizer, in each "Link column" block, set the heading and pick the menu.

---

## 6. Pre-book / shipping date messaging

The theme already shows:
- A **"Pre-book now · Shipping from 10 June 2026"** banner on the product page.
- A **Pre-book** vs **One-time** purchase toggle.

You can edit the wording in **Customize → Product page section → Purchase options**.

To delay actual fulfilment until 10 June 2026, in Shopify Admin:
- **Settings → Shipping & delivery** — add a custom delivery date note, or
- Use an app like *Shopify Order Printer* to print "Pre-book — ships 10 Jun 2026" on packing slips, or
- Simply leave orders **unfulfilled** until that date — Shopify will not auto-ship.

---

## 7. Currency, payments, taxes (India)

- **Settings → General**: Country = India, Currency = INR (₹).
- **Settings → Payments**: enable Razorpay or Shopify Payments (if available in your region).
- **Settings → Taxes**: India uses GST. If your turnover is under threshold, mark prices as **tax-inclusive** and disable tax charging.
- **Settings → Shipping**: set up zones (India domestic) with free shipping above ₹499 if you want to honour the on-site message.

---

## 8. Going live checklist

- [ ] Theme published
- [ ] Product created with all 4 variants and correct prices
- [ ] Product images uploaded
- [ ] Navigation menus set
- [ ] Footer social links visible
- [ ] Test order placed (use *Bogus Gateway* or real test mode)
- [ ] Domain connected (**Settings → Domains**)
- [ ] Remove password page (**Online Store → Preferences**)

---

## Useful Shopify CLI commands

```bash
# Live dev preview with hot reload
shopify theme dev --store=YOUR-STORE.myshopify.com

# Push current files to the store as unpublished theme
shopify theme push --unpublished --theme="Oneness v1"

# Pull live theme files down (back up before edits)
shopify theme pull --live

# List all themes on the store
shopify theme list

# Open admin in browser
shopify theme open
```

---

## Need to switch stores

If you previously logged into the old store via Shopify CLI:

```bash
shopify auth logout
shopify theme dev --store=YOUR-NEW-STORE.myshopify.com
```

It will prompt you to log into the new account.
