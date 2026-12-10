# Listy To-Do List (Next Session)

## 5 High-Leverage Upgrades
- [x] **1. Enable `web_search` for eBay & Mercari Comps** *(Brave Search active)*
  - Choose a provider: **Brave Search** (recommended for reliable `site:ebay.com` / `site:mercari.com` comps, free-tier API key), **DuckDuckGo** (key-free experimental plugin), or **Ollama Web Search** (key-free with `ollama signin`).
- [ ] **2. Set Up Batch Processing from `/Users/thomasstopski/Desktop/photos for Listy`**
  - Group item photos into subfolders by SKU/item (e.g. `2310-patagonia-fleece/`) with a quick `notes.txt` (weight, COGS, flaws), then run a batch into `listings-drafts/` and Nifty.ai.
- [x] **3. Standardize Telegram Photo-to-Draft Capture (`@thomas_listy_bot`)** *(Option B: auto-create unpublished Nifty.ai Draft)*
  - Send item photos + quick details (*SKU, weight, dimensions, COGS*) from your phone while prepping/weighing so drafts are waiting when you open the dashboard.
- [x] **4. Add a Lightweight SKU + COGS Tracker (`inventory.csv`) in `Listy`** *(seeded with #2309 & #2306; auto-updated on new drafts)*
  - Track `SKU`, `Item`, `COGS`, `Weight`, `Dimensions`, `Bin/Shelf`, and `Status` inside `/Users/thomasstopski/.openclaw/workspace/Listy` and back it up to GitHub.
- [x] **5. Pre-Set Category & Shipping Templates in `skills/reselling/SKILL.md`** *(Apparel, Shoes, Hard Goods/Collectibles)*
  - Add default measurement checklists and shipping tiers (Ground Advantage, Priority Cubic, Poshmark/Mercari labels) for your top categories (*Apparel*, *Shoes*, *Hard Goods/Collectibles*).

## Quick Morning Check
- [ ] Run `openclaw gateway restart` (if not restarted yet) so `memory_search` switches from keyword-only to live `ollama` / `nomic-embed-text` embeddings.
