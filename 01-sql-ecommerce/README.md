# E-commerce Sales & Delivery Analysis (SQL)

Analysis of more than 96,000 delivered orders from Olist, a Brazilian e-commerce marketplace, using **SQL (DuckDB)**. It looks at how sales evolved, which categories drive revenue, and how late deliveries relate to customer satisfaction.

**Key finding:** late orders score **2.27 / 5** on average, versus **4.29 / 5** for on-time orders. The drop depends on the length of the delay: scores average 2.99 when an order is 1-5 days late and 1.74 when it is 6-15 days late, then stop falling. **Keeping delays under 6 days matters more than fixing only the most extreme cases.**

---

## Business questions

| # | Question | Query |
|---|---|---|
| 1 | How are orders and revenue evolving over time? | [`01_monthly_sales.sql`](./sql/01_monthly_sales.sql) |
| 2 | Which product categories generate the most revenue? | [`02_top_categories.sql`](./sql/02_top_categories.sql) |
| 3 | How often do deliveries arrive late? | [`03_late_delivery_rate.sql`](./sql/03_late_delivery_rate.sql) |
| 4 | How long are the delays? | [`04_delay_length.sql`](./sql/04_delay_length.sql) |
| 5 | Where are late deliveries concentrated? | [`05_late_rate_by_state.sql`](./sql/05_late_rate_by_state.sql) |
| 6 | Do late orders get worse reviews? | [`06_delays_vs_reviews.sql`](./sql/06_delays_vs_reviews.sql) |
| 7 | Do scores keep falling as the delay gets longer? | [`07_delays_severity.sql`](./sql/07_delays_severity.sql) |

## Data

- **Source:** [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle)
- **Content:** 9 related tables, including orders, items, customers, products, sellers, payments and reviews
- **Sales period:** 2017-01 to 2018-08. Late 2016 has only a handful of orders, so it is excluded from the monthly sales trend.
- **Scope:** only orders with status `delivered`. Amounts are in Brazilian reais (R$).

## Tools

- **SQL on DuckDB:** multi-table joins, CTEs, window functions, conditional aggregation, `HAVING`, date arithmetic and medians
- **Python:** only to download the data, load it and run the queries

---

## Findings

### 1. Sales grew fast in 2017, then levelled off
- Monthly orders rose from **750** (2017-01) to a peak of **7,289** (2017-11), with revenue of R$988K that month. The timing is consistent with Black Friday, although the data alone cannot confirm it.
- Orders from January to August grew **2.4-fold** between 2017 and 2018 (21,998 to 52,783).
- Within 2018, volume stayed flat at roughly 6,100-7,100 orders per month.
- Average order value stayed between R$124 and R$149, so growth came from **more orders, not larger ones**.

### 2. Three categories generate a quarter of revenue

| Category | Units | Revenue (R$) | Avg. price (R$) | % of total |
|---|---|---|---|---|
| Health & beauty | 9,465 | 1,233,132 | 130.28 | 9.33% |
| Watches & gifts | 5,859 | 1,166,177 | 199.04 | 8.82% |
| Bed, bath & table | 10,953 | 1,023,435 | 93.44 | 7.74% |

- The top 3 account for **25.9%** of revenue and the top 10 for **62.4%**.
- They get there in different ways: watches & gifts relies on **price**, while bed, bath & table relies on **volume**, selling almost twice as many units at less than half the price.

### 3. One in 15 orders arrives late
- **6,534 of 96,470** delivered orders arrived after the estimated date (**6.77%**).
- The median delay is **7 days** and the average is **10.6**. A small group of extreme delays, up to 188 days, pulls the average up.

### 4. The highest rates and the highest volumes are in different places
- **By rate:** the six worst states are all in the northeast, led by Alagoas (21.4%) and Maranhão (17.4%).
- **By volume:** São Paulo (1,820) and Rio de Janeiro (1,495) account for **half of all late orders**.
- **Rio de Janeiro stands out on both:** it is the second-largest market and its late rate (12.1%) is 2.7 times São Paulo's (4.5%).

### 5. Late orders get much worse reviews

| Delivery | Reviews | Average score | 1-star reviews |
|---|---|---|---|
| On time | 89,944 | 4.29 | 6.6% |
| Late | 6,409 | 2.27 | 53.7% |

More than half of the reviews for late orders give 1 star, about **8 times** the on-time rate.

### 6. Most of the drop happens within the first days

| Delay | Late orders | % of late orders | Average score |
|---|---|---|---|
| 1-5 days | 2,770 | 42.4% | 2.99 |
| 6-15 days | 2,539 | 38.9% | 1.74 |
| More than 15 days | 1,225 | 18.7% | 1.73 |

Orders that are 6-15 days late score as badly as those more than 15 days late, and there are twice as many of them.

---

## Recommendations

1. **Act before a delay reaches 6 days.** 58% of late orders pass that point, where scores are at their lowest. Flag late orders early and prioritise them with the carrier.
2. **Prioritise Rio de Janeiro.** Matching São Paulo's late rate would mean around 940 fewer late orders, 14% of the total.
3. **Review delivery estimates and carriers in the northeast.** In the five worst states, more than 1 in 8 orders is late. Either improve logistics or set more realistic delivery dates.
4. **Track the on-time rate and the share of orders more than 5 days late** as customer satisfaction KPIs.

## Data quality check: same-day deliveries

The first version of this analysis gave a late rate of 8.11%. Splitting late orders by length of delay showed that **1,292 of them had arrived on the estimated date itself**: that date is stored at 00:00, so any delivery later that day was counted as late. Comparing dates without the time corrected the rate to 6.77%.

## Limitations

- The link between delays and reviews is a **correlation**. Late orders may also have other problems, such as damaged or wrong items, that this analysis does not isolate.
- **Revenue** is the sum of item prices. Shipping costs are not included.
- Rates for small states are less reliable. States with fewer than 100 delivered orders are excluded from the ranking.
- Some orders have no review and a few have more than one.

## Next steps

- Compare seller and customer states to test whether distance explains the delays.
- Build a Power BI dashboard with the main metrics.

---

## How to reproduce

```bash
pip install kagglehub duckdb pandas
python3 download_data.py   # download the dataset from Kaggle
python3 load_data.py       # build olist.duckdb
python3 run_all.py         # run every query in sql/
```

The raw data and the `.duckdb` file are not included in the repository.

## Project structure

```
01-sql-ecommerce/
├── README.md
├── download_data.py   # downloads the dataset
├── load_data.py       # loads the CSV files into DuckDB
├── explore.py         # lists tables and columns
├── execute.py         # runs a single query
├── run_all.py         # runs every query in sql/
└── sql/               # one query per business question
```

---

## Author

**Danny Barragán** · Madrid, Spain · [LinkedIn](https://www.linkedin.com/in/danny-barragan/) · dannybarragan14@gmail.com
