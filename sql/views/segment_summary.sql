DROP VIEW IF EXISTS segment_summary;

CREATE VIEW segment_summary AS
SELECT
    segment,
    region,
    category,
    sub_category,
    ROUND(SUM(sales), 2)                        AS total_sales,
    ROUND(SUM(profit), 2)                       AS total_profit,
    COUNT(DISTINCT order_id)                    AS order_count,
    ROUND(AVG(discount) * 100, 1)               AS avg_discount_pct,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)    AS profit_margin_pct
FROM orders
GROUP BY segment, region, category, sub_category
ORDER BY total_sales DESC;
