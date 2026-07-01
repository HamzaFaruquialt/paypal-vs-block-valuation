-- Phase 2 Ratio Queries: PayPal vs Block
-- Gross Margin
SELECT 
    ticker, fiscal_year,
    ROUND(
        MAX(CASE WHEN line_item = 'gross_profit' THEN value END) /
        MAX(CASE WHEN line_item = 'total_revenue' THEN value END) * 100
    , 2) AS gross_margin_pct
FROM financials
WHERE statement = 'IS'
GROUP BY ticker, fiscal_year
ORDER BY ticker, fiscal_year;

-- Operating Margin
SELECT 
    ticker, fiscal_year,
    ROUND(
        MAX(CASE WHEN line_item = 'operating_income' THEN value END) /
        MAX(CASE WHEN line_item = 'total_revenue' THEN value END) * 100
    , 2) AS operating_margin_pct
FROM financials
WHERE statement = 'IS'
GROUP BY ticker, fiscal_year
ORDER BY ticker, fiscal_year;

-- Net Margin
SELECT 
    ticker, fiscal_year,
    ROUND(
        MAX(CASE WHEN line_item = 'net_income' THEN value END) /
        MAX(CASE WHEN line_item = 'total_revenue' THEN value END) * 100
    , 2) AS net_margin_pct
FROM financials
WHERE statement = 'IS'
GROUP BY ticker, fiscal_year
ORDER BY ticker, fiscal_year;

-- Return on Equity (ROE)
SELECT 
    ticker, fiscal_year,
    ROUND(
        MAX(CASE WHEN line_item = 'net_income' THEN value END) /
        MAX(CASE WHEN line_item = 'total_equity' THEN value END) * 100
    , 2) AS roe_pct
FROM financials
GROUP BY ticker, fiscal_year
ORDER BY ticker, fiscal_year;

-- Free Cash Flow Margin
SELECT 
    ticker, fiscal_year,
    ROUND(
        (MAX(CASE WHEN line_item = 'operating_cash_flow' THEN value END) +
        MAX(CASE WHEN line_item = 'capex' THEN value END)) /
        MAX(CASE WHEN line_item = 'total_revenue' THEN value END) * 100
    , 2) AS fcf_margin_pct
FROM financials
GROUP BY ticker, fiscal_year
ORDER BY ticker, fiscal_year;

-- Current Ratio For Liquidity
SELECT 
    ticker, fiscal_year,
    ROUND(
        MAX(CASE WHEN line_item = 'current_assets' THEN value END) /
        MAX(CASE WHEN line_item = 'current_liabilities' THEN value END)
    , 2) AS current_ratio
FROM financials
GROUP BY ticker, fiscal_year
ORDER BY ticker, fiscal_year;

-- Revenue Growth Year over Year
SELECT 
    ticker, fiscal_year,
    ROUND(
        (value - LAG(value) OVER (PARTITION BY ticker ORDER BY fiscal_year)) /
        LAG(value) OVER (PARTITION BY ticker ORDER BY fiscal_year) * 100
    , 2) AS revenue_growth_pct
FROM financials
WHERE line_item = 'total_revenue'
ORDER BY ticker, fiscal_year;