-- Phase 3: Relative Valuation - PayPal vs Block

-- Comps Table: Live Market Multiples
SELECT
    metric,
    MAX(CASE WHEN ticker = 'PYPL' THEN value END) AS pypl,
    MAX(CASE WHEN ticker = 'XYZ' THEN value END) AS xyz
FROM market_data
GROUP BY metric
ORDER BY metric;

-- Bitcoin Normalization: EV / Gross Profit
SELECT
    m.ticker,
    m.value AS enterprise_value,
    f.value AS gross_profit_2025,
    ROUND(m.value / f.value, 2) AS ev_gross_profit
FROM market_data m
JOIN financials f
    ON m.ticker = f.ticker
WHERE m.metric = 'enterprise_value'
    AND f.statement = 'IS'
    AND f.line_item = 'gross_profit'
    AND f.fiscal_year = 2025;