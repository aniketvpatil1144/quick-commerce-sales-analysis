# Quick-commerce sales analysis: SQL + Power BI

End-to-end analysis of a snack and beverage brand selling on **Blinkit, Zepto and Swiggy Instamart** across 6 Indian cities, from raw tables to a 5-page Power BI report.

> **Demo project:** all data here is made-up sample data that I generated to show my approach. It is not client data.

🔗 **Live 9-page interactive report:** https://aniketvpatil1144.github.io/#report

---

## Business questions

| # | Question | Answer from the data (Nov 2026) |
|---|----------|------------------|
| 1 | Which app is growing fastest month on month? | Blinkit and Zepto both grew 23.2% in November; Blinkit is the largest at ₹48.1 L |
| 2 | What sells best in each city? | Protein bar (pack of 6) is #1 in 5 of 6 cities; peanut butter leads in Hyderabad |
| 3 | Which products will run out before a 7-day lead time? | 4 products: trail mix, protein bar, rolled oats and organic honey |
| 4 | Are we on pace for the monthly target? | Finished at 99.6% of target, slightly behind pace from day 28 |
| 5 | Which platform gives the best return on ads? | Blinkit, at 6.0× ROAS, vs 5.0× Zepto and 4.0× Swiggy Instamart |

## Dataset

| File | Rows | Description |
|------|-----:|-------------|
| `data/orders.csv` | 19,656 | One row per day, platform, city and product (Sep–Nov 2026) |
| `data/products.csv` | 12 | Products, categories and prices |
| `data/cities.csv` | 6 | Cities and regions |
| `data/platforms.csv` | 3 | Quick-commerce apps |
| `data/ad_spend.csv` | 273 | Daily ad spend per platform |
| `data/monthly_targets.csv` | 9 | Monthly GMV target per platform |
| `data/inventory.csv` | 12 | Stock on hand at 30 Nov 2026 |
| `data/purchase_orders.csv` | 7 | Open purchase orders |

## SQL (MySQL 8)

| File | What it shows |
|------|---------------|
| `sql/01_schema_and_load.sql` | Tables, keys and CSV load |
| `sql/02_monthly_growth_by_platform.sql` | CTE + `LAG()` for month-on-month growth |
| `sql/03_top_products_per_city.sql` | `ROW_NUMBER()` ranking inside each city |
| `sql/04_stock_out_risk.sql` | Days of cover, open POs and `CASE` status logic |
| `sql/05_mtd_pace_vs_target.sql` | Running `SUM() OVER` vs target and time elapsed |
| `sql/06_roas_by_platform.sql` | Joining sales with ad spend for ROAS |

## Power BI

**Data model (star schema)**

```
              dim_date
                 │
dim_product ── fact_sales ── dim_city
                 │
            dim_platform ── fact_targets
                 │
              fact_ads        fact_inventory ── dim_product
```

**Report pages** (live at https://aniketvpatil1144.github.io/#report)

1. **Overview:** KPI cards with sparklines, daily GMV with 7-day average, target gauge, and cross-filtering by platform, category and city.
2. **Platform and city:** Platform × city heatmap, weekly GMV by platform, top 10 products, and ad spend vs ROAS.
3. **Brand WBR:** Scorecard for 16 brands: week GMV, WoW, 13-week sparkline and November RAG, with drill-down by platform.
4. **Marketplaces and pricing:** Amazon, Flipkart and Myntra net GMV, price index vs growth, return rates, and a discount what-if.
5. **Demand forecast:** December forecast with an 80% band, November backtest (MAPE, bias), weekday index and a buying plan.
6. **Inventory health:** Lead-time and safety-stock sliders, days of cover with RAG colours, and a reorder table.
7. **Customers (RFM):** 7 RFM segments, recency vs spend scatter, cohort retention heatmap and an action for each segment.
8. **Service BU:** Actual vs projected vs target by vertical, 6-month trend, DSO against a 45-day policy, and CSAT.
9. **Data view:** The fact_sales table behind the visuals, filtered by the slicers, with paging.

Pages 3, 4, 5 and 7 use extra made-up datasets (16 brands, 22 marketplace listings, 2,400 customers) that live in the web page.

**Files**

- `powerbi/dax_measures.dax`: all measures (Total GMV, MoM %, 7-day average, Target achieved %, RAG status, ROAS, DRR, days of cover)
- `powerbi/theme.json`: report theme (colours, fonts, card style)

**Rebuild it in Power BI Desktop**

1. *Get data → Text/CSV* and load every file in `data/`.
2. In Power Query, set data types and rename `orders` to `fact_sales`.
3. Create `dim_date` with `CALENDAR(DATE(2026,9,1), DATE(2026,11,30))` and mark it as the date table.
4. Create the relationships shown above (one-to-many from each dimension).
5. Paste the measures from `dax_measures.dax`.
6. *View → Themes → Browse for themes* and choose `theme.json`.

## Tools

MySQL · Power BI · DAX · Power Query · Excel

---
**Aniket Patil** · Senior Data Analyst · [Portfolio](https://aniketvpatil1144.github.io) · [LinkedIn](https://www.linkedin.com/in/aniket-v-patil)
