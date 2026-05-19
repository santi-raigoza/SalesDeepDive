DROP VIEW IF EXISTS discount_impact;

CREATE VIEW discount_impact AS
SELECT
    CASE
        WHEN discount = 0           THEN '0%'
        WHEN discount <= 0.10       THEN '1–10%'
        WHEN discount <= 0.20       THEN '11–20%'
        WHEN discount <= 0.30       THEN '21–30%'
        WHEN discount <= 0.50       THEN '31–50%'
        ELSE '50%+'
    END                                         AS discount_band,
    COUNT(*)                                    AS row_count,
    ROUND(SUM(sales), 2)                        AS total_sales,
    ROUND(SUM(profit), 2)                       AS total_profit,
    ROUND(AVG(discount) * 100, 1)               AS avg_discount_pct,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)    AS profit_margin_pct
FROM orders
GROUP BY discount_band
ORDER BY avg_discount_pct;
