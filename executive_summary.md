# Executive Summary — Superstore Sales Deep Dive

**Period analyzed:** January 2014 – December 2017  
**Dataset:** 9,994 order lines across 4 regions, 3 categories, 17 sub-categories  
**Total revenue:** $2.30M | **Total profit:** $286K | **Overall margin:** 12.5%

---

## What Happened

Revenue grew 51% over four years — from $484K in 2014 to $733K in 2017 — with consistent Q4 spikes each year driven by holiday and fiscal year-end purchasing. All four regions were profitable at the aggregate level, with the West leading at 14.9% margin and Central lagging at 7.9%.

However, revenue growth masked a structural profitability problem: the business was simultaneously growing sales and destroying margin through aggressive discounting and a small set of loss-making product lines.

**Top profit drivers (sub-category):** Copiers ($56K), Phones ($45K), Accessories ($42K)  
**Loss-making sub-category:** Tables — $207K in revenue, -$18K in profit (negative margin)

---

## Why It Happened

**1. Discounting past the break-even point**

The data shows a clear margin cliff tied to discount depth:

| Discount Band | Profit Margin |
|---|---|
| 0% | +29.5% |
| 1–10% | +16.6% |
| 11–20% | +11.6% |
| 21–30% | **-10.1%** |
| 31–50% | -24.8% |
| 50%+ | -119.2% |

1,393 orders (14% of all orders) carried discounts above 20%. Combined, these orders generated $362K in revenue but lost $135K in profit — wiping out nearly half of the company's total earnings.

**2. Furniture margin drag**

Furniture is the company's second-highest revenue category but worst by margin. Tables in particular carry a -8.6% margin across 4 years. The sub-category generates revenue but consistently costs the business money to fulfill.

**3. Regional discount discipline**

The Central region's 7.9% margin (vs. the West's 14.9%) correlates with higher average discount rates in that region — particularly in the Office Supplies category, where Central Binders averaged 52.6% discounts across 165 orders.

---

## Recommendations

**1. Cap discounts at 20% without VP approval**  
Every order with a discount above 20% ran at a negative margin. Restricting discounts to 20% max would eliminate the -$135K drag from over-discounted orders. A hard approval gate above that threshold would immediately improve margin without requiring any revenue change.

**2. Review the Tables sub-category pricing or discontinue**  
Tables generated $207K in revenue over four years but returned -$18K in profit. If cost structure cannot be improved, the line should be repriced or cut. The margin loss is not recoverable through volume — the unit economics are negative at current pricing.

**3. Shift sales incentives toward Copiers, Phones, and Accessories**  
These three sub-categories produced $141K in combined profit — 49% of total company profit — on roughly 18% of revenue. Reallocating sales effort and marketing spend toward high-margin Technology sub-categories would improve total profit without requiring revenue growth.

---

## 90-Day Forecast (Jan–Mar 2018)

Model: Facebook Prophet with multiplicative yearly seasonality  
Evaluation: MAE $12,023 (28% of avg monthly sales), RMSE $15,637 on 10-month held-out test set

| Month | Forecast | 95% Confidence Interval |
|---|---|---|
| January 2018 | $36,567 | $27,018 – $45,962 |
| February 2018 | $19,564 | $9,744 – $28,646 |
| March 2018 | $70,739 | $60,775 – $81,676 |

Q1 2018 follows the historical pattern: a post-holiday dip in January and February followed by a strong March rebound. Combined Q1 forecast: **~$127K**, consistent with Q1 performance in prior years. Confidence intervals widen each month, reflecting normal uncertainty growth in forward forecasts.
