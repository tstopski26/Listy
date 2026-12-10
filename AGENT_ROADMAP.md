# Listy 14-Area Agent Optimization Roadmap

**Active Platforms:** eBay & Poshmark *(phasing out Mercari, Depop, and Etsy in 2026)*

1. **Inventory Sourcing** — Telegram sourcing copilot (`@thomas_listy_bot`): snap tag/item → Brave comps + max buy price for target ROI; auto-log COGS/store.
2. **Photos** — Local macOS Vision optimizer (`scripts/optimize_photo.swift`): auto-sort (Hero → Details → Tags → Flaws), remove backgrounds onto `#FFFFFF`, 1:1 square-crop, exclude whiteboard spec photo.
3. **Listing** — Option B Telegram-to-Nifty Draft: generate SEO titles/descriptions/pricing and save unpublished Nifty.ai drafts with weight/dimensions pre-filled.
4. **Inventory Management** — `Listy/inventory.csv` single source of truth synced with Nifty drafts (`SKU`, `Bin_Shelf`, `COGS`, `List_Price`, `Date_Added`, `Status`).
5. **Time-Based Inventory Clearance Strategy** — Weekly automated scan of `Date_Added` for **eBay-only** markdown gates at **90 days**, **150 days**, and **210 days** (no deals/markdowns on Poshmark).
6. **Pulling and Packaging** — Morning Telegram pick list sorted by `Bin_Shelf` with pre-recorded box dimensions and weight.
7. **Label Creation** — Carrier rate comparison at print time using recorded `L×W×H` + weight (while listings use preset fixed-rate shipping categories by item type & weight; `$10.95` preset for `<10 lbs`, calculated only for `>=10 lbs` / oversized).
8. **Post Office Drop Off** — Snap drop-off receipt to `@thomas_listy_bot` to log confirmation and guard eBay 1-business-day handling SLA.
9. **Buyer / Customer Communication** — Draft-only reply assistant + instant offer net-profit calculator.
10. **Returns, Refunds, Restock** — Return triage loop updating `inventory.csv` P&L, restock status, and condition notes.
11. **Distributions** — Weekly/monthly net profit, tax reserve %, sourcing budget %, and safe owner draw calculator.
12. **Statistics** — Weekly dashboard/Telegram scorecard (Revenue, Net Margin, Avg COGS, STR, Days-to-Sell, eBay vs. Poshmark).
13. **Business Trajectory / Growth Planning** — Monthly analysis of highest profit-per-hour categories, active-listing targets, and progress toward the **2027 $40K–$50K Net Profit milestone** for LLC formation.
14. **Tax Preparation / Tax Reduction ("Taxi")** — Year-round Schedule C expense, COGS, supplies, and write-off logger; ingests your monthly **MileIQ** report (CSV/PDF) via Telegram/dashboard to apply the current-year IRS mileage deduction automatically.
