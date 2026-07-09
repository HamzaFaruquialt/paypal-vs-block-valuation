# PayPal vs Block: Comparative Equity Valuation

## Overview
A comparative equity valuation analyzing whether the market's valuation gap between PayPal (PYPL) and Block (XYZ) is justified by their underlying financial fundamentals, or if one is mispriced relative to the other.

## Status
Complete. Phases 1–5 finished (data pipeline, ratio analysis, relative valuation, Power BI dashboard, and recommendation memo).

## Dashboard Preview
| Gross Margin Trends | Bitcoin Distortion | Valuation Multiples | Key Finding |
|---|---|---|---|
| ![](page%201.png) | ![](page%202.png) | ![](page%203.png) | ![](page%204.png) |

**[View Full Dashboard (PDF)](Comparative%20Equity%20Valuation%20Financial%20Dashboard.pdf)**
**[View Recommendation Memo (PDF)](Project2_Recommendation_Memo.pdf)**

## Tech Stack
- PostgreSQL (data storage and querying)
- Python (psycopg2, pandas) for data ingestion
- SQL for ratio analysis and valuation queries
- Excel for raw data staging
- Power BI for dashboard and visualization

## Project Structure
- `project2_raw_data.xlsx` — raw financial statement data and market multiples
- `load_financials.py` — ingests 5-year financial statement data into PostgreSQL
- `load_comps.py` — ingests live market multiples into PostgreSQL
- `phase2_ratio_queries.sql` — profitability, growth, and liquidity ratio queries
- `phase3_valuation_queries.sql` — relative valuation and Bitcoin normalization queries
- `Comparative Equity Valuation Financial Dashboard.pdf` — Power BI dashboard export (4 pages)
- `Project2_Recommendation_Memo.pdf` — analyst-style recommendation memo

## Methodology

**Phase 1–2:** Pulled 5 years of financial statements (income statement, balance sheet, cash flow) for both companies, loaded into PostgreSQL, and calculated 7 core ratios: gross margin, operating margin, net margin, ROE, FCF margin, current ratio, and revenue growth YoY.

**Phase 3:** Pulled live market data (price, market cap, enterprise value, P/E, EV/EBITDA, P/FCF) and built a comps table. Identified that Block's Bitcoin pass-through revenue (42%+ of total sales in 2024) distorts revenue and earnings-based multiples. Normalized the comparison using EV/Gross Profit, a Bitcoin-neutral metric.

**Phase 4:** Built a 4-page Power BI dashboard visualizing gross margin trends, the Bitcoin revenue distortion, the full comps table, and the EV/Gross Profit normalization finding.

**Phase 5:** Synthesized the analysis into a one-page analyst-style recommendation memo with a clear verdict.

## Key Finding
On headline multiples, Block trades at a ~7x premium to PayPal on trailing P/E. Once normalized for Bitcoin distortion using EV/Gross Profit, that gap narrows to ~1.4x. This suggests most of the apparent overvaluation is a Bitcoin accounting artifact, not genuine mispricing. Block's smaller residual premium is reasonably justified given its improving margin trajectory, while PayPal's discount reflects a mature, slowing-growth profile rather than being mispriced.

## Recommendation
Hold / neutral on both names. Once the Bitcoin distortion is removed, the two companies are valued similarly and neither is clearly mispriced — the market is pricing both about right. The choice between them comes down to investor preference: Block for growth with higher volatility, PayPal for stability and predictable cash generation.
