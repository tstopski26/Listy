---
name: nifty-draft-listing
description: Create a Nifty.ai draft listing from item photos and details via the OpenClaw browser dashboard, saving an unpublished draft under Drafts.
---

# Create a Nifty.ai Draft Listing

Use this procedure when the user explicitly asks to create a draft listing in Nifty.ai. Never publish or click List item without explicit approval.

## 1. Open the New Item Form

- Navigate directly to `https://app.nifty.ai/inventory/add` using `browser(action="navigate", dashboard="nifty-login", targetUrl="https://app.nifty.ai/inventory/add")` because clicking the Add button on `/inventory` can fail when covered by an overlay.
- Run `browser(action="snapshot", dashboard="nifty-login")` to capture current form refs.

## 2. Optimize, Stage, and Upload Media

- Optimize buyer-facing photos locally into `/tmp/openclaw/uploads/` using `/Users/thomasstopski/.openclaw/workspace/Listy/scripts/optimize_photo <in> <out>` (pass `--keep-bg` for dark/light-up shots so glow is preserved) in display order (Hero first); exclude internal box-note, weight-sticker, or whiteboard spec photos, and copy any `.mp4` demo video into `/tmp/openclaw/uploads/` as well because `browser(action="upload")` rejects paths outside the inbound/uploads directory.
- Call `browser(action="upload", profile="openclaw", element="input[type='file']", paths=[...])` using `element: "input[type='file']"` because the dropzone intercepts clicks on the Choose File ref.

## 3. Fill All Derivable Fields

- Re-snapshot with `mode="efficient"` after upload to refresh refs.
- Use `browser(action="act", dashboard="nifty-login", request={kind:"batch", actions:[...]})` with `kind:"click"` for marketplace/condition buttons and `kind:"type"` for textboxes (avoid `kind:"fill"` without `fields`).
- Keep only the user's active marketplaces pressed (eBay, Poshmark, Mercari).
- Populate Title (≤80 chars), Brand, Category, Description, Condition, Color, Price, SKU, and actual package **weight (lb/oz)** and **dimensions (L × W × H)** directly in their form fields rather than tucking specs only into Private Notes.

## 4. Save as Draft and Verify

- Snapshot with `query="Save as draft"` until the button no longer shows `[disabled]` (it stays disabled while photo uploads finish).
- Click `Save as draft`, wait briefly, and snapshot with `query="Drafts"` to verify the URL changed to `https://app.nifty.ai/inventory/edit/<id>` with `Back to drafts` visible.
