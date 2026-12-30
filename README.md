# Data Analyst Portfolio

Hi, I'm **Danny Barragán**, a financial analyst with experience in controlling, FP&A and business analysis, moving into data analytics. This repository collects projects where I apply **SQL, Python and Power BI** to real business questions, combining a finance background with hands-on data and coding skills.

📍 Madrid, Spain · 🗣️ Spanish · English · French
🔗 [LinkedIn](https://www.linkedin.com/in/danny-barragan/) · ✉️ dannybarragan14@gmail.com

_Last updated: 2026-12-30_

---

## Projects

| # | Project | Tools | Business question | Status |
|---|---------|-------|-------------------|--------|
| 01 | [E-commerce Sales & Delivery Analysis](./01-sql-ecommerce) | SQL (DuckDB), Python | How do sales evolve, which categories and regions lead, and do late deliveries hurt customer satisfaction? | ✅ SQL analysis done · 🚧 Power BI dashboard pending |
| 02 | Python end-to-end analysis | Python (pandas, matplotlib) | _To be defined_ | ⏳ Planned |
| 03 | FP&A dashboard | Power BI | Budget vs. actuals and variance analysis | ⏳ Planned |
| 04 | Company valuation case (DCF + multiples) | Excel / Python | What is the intrinsic value of a listed company? | ⏳ Planned |

**Project 01 in one line:** late orders score **2.27 / 5** on average versus **4.29 / 5** for on-time orders, and scores bottom out once a delay passes 5 days. Figures, method and recommendations are in the [project README](./01-sql-ecommerce).

---

## Skills

- **SQL (DuckDB):** multi-table joins, CTEs, window functions, conditional aggregation, `HAVING`, date arithmetic, medians
- **Python:** data loading and automation scripts; pandas analysis coming in project 02
- **BI & reporting:** Power BI, Excel
- **Domain:** financial controlling, FP&A, valuation

---

## Repository structure

```
data-analyst-portfolio/
├── README.md
├── 01-sql-ecommerce/        # SQL analysis (Olist dataset)
├── 02-python-analysis/      # planned
├── 03-fpa-dashboard/        # planned
└── 04-valuation-case/       # planned
```

Each project folder has its own README covering the problem, data, method, findings, recommendations and limitations.

---

## How to run the projects

Datasets come from [Kaggle](https://www.kaggle.com/) and are **not stored in this repo**. Each project README includes download instructions (via `kagglehub`).

```bash
pip install kagglehub duckdb pandas
```

> Credentials such as `kaggle.json` are never committed to this repository.

---

## About this portfolio

I'm building these projects as I complete my SQL and Python training, and I update them as I learn. Feedback is welcome, feel free to open an issue or reach out on LinkedIn.