# PayPal vs Block: Comparative Equity Valuation

## Overview
A comparative equity valuation analyzing whether the market's valuation gap between PayPal (PYPL) and Block (XYZ) is justified by their underlying financial fundamentals, or if one is mispriced relative to the other.

## Status
Phases 1-3 complete. Power BI dashboard (Phase 4) and recommendation memo (Phase 5) in progress.

## Tech Stack
- PostgreSQL (data storage and querying)
- Python (psycopg2, pandas) for data ingestion
- SQL for ratio analysis and valuation queries
- Excel for raw data staging
- Power BI (in progress) for visualization

## Project Structure
- `project2_raw_data.xlsx` — raw financial statement data and market multiples
- `load_financials.py` — ingests 5-year financial statement data into PostgreSQL
- `load_comps.py` — ingests live market multiples into PostgreSQL
- `phase2_ratio_queries.sql` — profitability, growth, and liquidity ratio queries
- `phase3_valuation_queries.sql` — relative valuation and Bitcoin normalization queries

## Methodology

**Phase 1-2:** Pulled 5 years of financial statements (income statement, balance sheet, cash flow) for both companies, loaded into PostgreSQL, and calculated 7 core ratios: gross margin, operating margin, net margin, ROE, FCF margin, current ratio, and revenue growth YoY.

**Phase 3:** Pulled live market data (price, market cap, enterprise value, P/E, EV/EBITDA, P/FCF) and built a comps table. Identified that Block's Bitcoin pass-through revenue (42%+ of total sales in 2024) distorts revenue and earnings-based multiples. Normalized the comparison using EV/Gross Profit, a Bitcoin-neutral metric.

## Key Finding
On headline multiples, Block trades at a ~7x premium to PayPal on trailing P/E. Once normalized for Bitcoin distortion using EV/Gross Profit, that gap narrows to ~1.4x — suggesting most of the apparent overvaluation is a Bitcoin accounting artifact, not genuine mispricing. Block's smaller residual premium is reasonably justified given its improving margin trajectory, while PayPal's discount reflects a mature, slowing-growth profile rather than being mispriced.

## Next Steps
- Power BI dashboard visualizing ratio trends and the comps table
- 1-2 page recommendation memo