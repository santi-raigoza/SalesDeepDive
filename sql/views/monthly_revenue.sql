DROP VIEW IF EXISTS monthly_revenue;

CREATE VIEW monthly_revenue AS
SELECT
    strftime('%Y-%m', order_date)          AS month,
    ROUND(SUM(sales), 2)                   AS total_sales,
    ROUND(SUM(profit), 2)                  AS total_profit,
    COUNT(DISTINCT order_id)               AS order_count,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY strftime('%Y-%m', order_date)
ORDER BY month;
