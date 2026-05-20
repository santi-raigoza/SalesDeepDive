# Sales Deep Dive

A end-to-end sales analytics project on the Superstore dataset answering three questions: what happened, why it happened, and what to do next.

---

## Key Findings

- **Revenue grew 51% from 2014 to 2017** ($484K → $733K) with consistent Q4 seasonality, but overall margin held at just 12.5% — growth masked a structural profitability problem.

- **Discounts above 20% are destroying value.** 1,393 orders (14% of all transactions) carried discounts above 20% and generated a combined loss of -$135K, wiping out nearly half of total profit. Orders with no discount averaged a 29.5% margin; orders with 50%+ discounts averaged -119%.

- **Three sub-categories drive half the company's profit.** Copiers, Phones, and Accessories produced $141K in combined profit — 49% of total — on 18% of revenue. Meanwhile, the Tables sub-category lost $18K on $207K in sales and should be repriced or discontinued.

---

## Project Structure

```
├── data/
│   └── Superstore.csv          # Source data (9,994 rows, 2014–2017)
├── notebooks/
│   ├── 01_eda.ipynb            # Exploratory data analysis
│   └── 02_forecast.ipynb      # Prophet time series forecast
├── outputs/
│   ├── *.png                   # All charts
│   └── forecast_output.csv     # 90-day forward forecast
├── sql/
│   ├── views/                  # CREATE VIEW definitions
│   └── queries/                # Saved ad-hoc queries
├── executive_summary.md        # 1-page findings and recommendations
├── load_to_sqlite.py           # Loads CSV into superstore.db
└── requirements.txt
```

---

## Tools

| Purpose | Tool |
|---|---|
| Data storage | SQLite (via sqlite3) |
| Data manipulation | pandas |
| Visualization | matplotlib, seaborn |
| Forecasting | Prophet (Meta) |
| Stationarity test | statsmodels (ADF) |
| Model evaluation | scikit-learn |
| Notebook environment | Jupyter |
| Dashboard | Tableau Public *(link below)* |

---

## Dashboard

> Tableau Public dashboard — *coming soon*

---

## How to Run

**1. Install dependencies**
```bash
pip3 install -r requirements.txt
```

**2. Load the data into SQLite**
```bash
python3 load_to_sqlite.py
```

Expected output:
```
Inserted 9,994 rows into 'orders'
Created view from discount_impact.sql
Created view from monthly_revenue.sql
Created view from segment_summary.sql
orders row count: (9994,)
date range: ('2014-01-03 00:00:00', '2017-12-30 00:00:00')
```

**3. Run the notebooks**
```bash
jupyter notebook
```

Open `notebooks/01_eda.ipynb` for EDA, then `notebooks/02_forecast.ipynb` for the forecast. All charts are saved automatically to `outputs/`.

**4. Read the write-up**

See `executive_summary.md` for the full findings, root cause analysis, and three recommendations with supporting numbers.
