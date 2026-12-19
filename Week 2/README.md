# 🧸 Maven Fuzzy Factory: E-commerce Sales Performance & Customer Behaviour Analysis

![SQL](https://img.shields.io/badge/SQL-MySQL-4479A1?logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?logo=powerbi&logoColor=black)
![Excel](https://img.shields.io/badge/Excel-Data%20Prep-217346?logo=microsoftexcel&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

**AnalystLab Africa Experience Lab, Week 2, Track 1: Data Analytics**

An end-to-end analysis of an online plush-toy retailer: data cleaning in MySQL, business analysis in SQL, an interactive Power BI dashboard, and seven data-backed recommendations for management.

---

## 📌 Table of Contents

1. [Project Overview](#-project-overview)
2. [Business Problem](#-business-problem)
3. [Dataset](#-dataset)
4. [Tools Used](#-tools-used)
5. [Repository Structure](#-repository-structure)
6. [Data Preparation](#-data-preparation)
7. [SQL Analysis](#-sql-analysis)
8. [Power BI Dashboard](#-power-bi-dashboard)
9. [Key Metrics](#-key-metrics)
10. [Key Insights & Recommendations](#-key-insights--recommendations)
11. [How to Reproduce](#-how-to-reproduce)
12. [Limitations](#-limitations)
13. [Author](#-author)

---

## 📖 Project Overview

Maven Fuzzy Factory is an e-commerce company that sells plush toys online. Management wants to understand how its website performs, which products and marketing channels drive sales, how customers behave, and where revenue is lost through refunds.

This project analyses **March 2012 to March 2015** of sessions, pageviews, orders, order items, products and refunds to answer those questions.

## 🎯 Business Problem

> How can Maven Fuzzy Factory improve revenue and customer conversion by understanding its sales, traffic, product performance and refunds?

**Objectives**

- Measure overall business performance (orders, revenue, average order value, refunds).
- Identify the best-performing products and marketing channels.
- Understand website traffic by source and device.
- Measure the session-to-order conversion rate.
- Analyse refunds and find where they are concentrated.
- Provide actionable recommendations for management.

## 🗂 Dataset

Six related tables, supplied with a data dictionary.

| Table | Description | Primary Key | Foreign Keys |
|---|---|---|---|
| `website_sessions` | One row per visit: source, campaign, content, device, repeat flag | `website_session_id` | `user_id` |
| `website_pageviews` | One row per page viewed in a session | `website_pageview_id` | `website_session_id` |
| `orders_mav` | One row per order: price, cost of goods, items purchased | `order_id` | `website_session_id`, `user_id`, `primary_product_id` |
| `order_items` | One row per item in an order | `order_item_id` | `order_id`, `product_id` |
| `order_item_refunds` | One row per refunded item | `order_item_refund_id` | `order_item_id`, `order_id` |
| `products` | Product catalogue | `product_id` | none |

**Relationships**

```
website_sessions ──< website_pageviews
website_sessions ──1 orders_mav ──< order_items >── products
                                         │
                                         └──< order_item_refunds
```

## 🛠 Tools Used

| Tool | Purpose |
|---|---|
| **MySQL** | Data import, cleaning, business analysis queries |
| **Excel / Power Query** | Data inspection and preparation |
| **Power BI** | Interactive dashboard, DAX measures |
| **GitHub** | Version control and portfolio |

## 📁 Repository Structure

```
├── data/                    # Raw CSV files and data dictionary
├── sql/
│   ├── 01_data_cleaning.sql # Import, column fixes, date conversion, validation
│   └── 02_business_analysis.sql  # The 10 business questions
├── dashboard/
│   └── maven_fuzzy_factory.pbix
├── images/                  # Dashboard screenshots
│   ├── executive_summary.png
│   ├── website_performance.png
│   └── refund_analysis.png
├── report/
│   └── analytical_report.pdf
└── README.md
```

> Adjust the file names above to match your actual repository.

## 🧹 Data Preparation

Done in MySQL (`sql/01_data_cleaning.sql`):

1. **Import and inspect:** loaded all six CSV files with `LOAD DATA LOCAL INFILE` and checked structure with `DESCRIBE`.
2. **Fixed hidden BOM characters:** the CSVs were saved as UTF-8 with a byte order mark, so the first column of each table imported with a corrupted name (for example `ï»¿order_id`). Renamed each with `ALTER TABLE ... RENAME COLUMN`, and renamed the refunds key to `order_item_refund_id` to match the data dictionary.
3. **Converted dates:** `created_at` imported as text, so each table got a new `DATETIME` column filled with `STR_TO_DATE(created_at, '%c/%e/%Y %H:%i')`, then the old column was dropped and replaced.
4. **Validated:** counted null dates per table after conversion (nulls would mean a format mismatch) and confirmed the first and last session dates.
5. **Handled blanks:** sessions with blank `utm_source`, `utm_campaign` or `utm_content` are treated as direct or organic traffic.

## 🔍 SQL Analysis

All ten required questions are answered in `sql/02_business_analysis.sql`.

| # | Business question | Result |
|---|---|---|
| 1 | Total unique orders | **32,313** |
| 2 | Total revenue | **$1,938,509.75** |
| 3 | Top products by revenue | Mr. Fuzzy $1.21M, Forever Love Bear $347.7K, Birthday Sugar Panda $229.3K, Hudson River Mini Bear $150.5K (only 4 products exist) |
| 4 | Best-performing product types | Mr. Fuzzy leads on units, revenue and profit (no category column, so product name is used) |
| 5 | Sources with most sessions | gsearch (316,035), unknown/direct (83,328), bsearch (62,823), socialbook (10,685) |
| 6 | Device with most traffic | Desktop 327,027 (69.2%), mobile 145,844 (30.8%) |
| 7 | Session-to-order conversion | **6.83%** |
| 8 | Refund count and value | **1,731** refunds worth **$85,338.69** |
| 9 | Highest and lowest revenue months | Highest: **December 2014 ($144,823.02)**. Lowest: **March 2012 ($2,999.40)** |
| 10 | Average order value | **$59.99** |

**Example query: session-to-order conversion rate**

```sql
SELECT COUNT(DISTINCT s.website_session_id) AS sessions,
       COUNT(DISTINCT o.order_id)           AS orders,
       ROUND(COUNT(DISTINCT o.order_id) /
             COUNT(DISTINCT s.website_session_id) * 100, 2) AS conversion_rate_pct
FROM website_sessions s
LEFT JOIN orders_mav o
       ON s.website_session_id = o.website_session_id;
```

## 📊 Power BI Dashboard

A three-page interactive dashboard with date slicers on every page and a product slicer on the Website Performance page.

| Page | What it shows |
|---|---|
| **Executive Summary** | Orders, revenue, refunds, AOV, sessions, conversion, revenue by month and product, sessions by source and device |
| **Website Performance** | Sessions, pageviews, orders, conversion and refund rate, sessions by month, source, campaign and ad content |
| **Refund Analysis** | Refunded orders and items, refund amount and rate, refunds by product and month, filters by source, campaign and content |

![Executive Summary](images/executive_summary.png)
![Website Performance](images/website_performance.png)
![Refund Analysis](images/refund_analysis.png)

## 📈 Key Metrics

| Metric | Value |
|---|---|
| Total orders | 32,313 |
| Revenue | $1.94M |
| Average order value | $59.99 |
| Items sold | 40,025 |
| Product cost | $722.37K (about 63% gross margin) |
| Website sessions | 472,871 |
| Conversion rate | 6.83% |
| Customers | 31,696 |
| Total refunds | $85.34K |
| Refund rate | 4.32% |

## 💡 Key Insights & Recommendations

| # | Insight | Recommendation |
|---|---|---|
| 1 | **One product drives the business.** The Original Mr. Fuzzy earns about 62% of revenue and sells about 60% of all items. | Protect its supply and quality, and promote the other three products to reduce dependence. |
| 2 | **Revenue is growing fast and is seasonal, but conversion is the biggest lever.** Monthly revenue grew from $3.0K (Mar 2012) to $144.8K (Dec 2014), with clear November and December peaks every year. Still, only 6.83% of 472,871 sessions become orders; +1 percentage point is worth about 4,700 orders (~$283K). | Plan stock and campaigns ahead of the Q4 peak, and A/B test landing pages, product pages and checkout before buying more traffic. |
| 3 | **Traffic depends on Google paid search.** Gsearch is ~67% of sessions and the nonbrand campaign ~71%. Socialbook is only ~2%. | Compare conversion and revenue per session by channel, shift budget to the best, review socialbook, grow brand and organic traffic. |
| 4 | **Desktop dominates.** 69% of sessions are desktop, 31% mobile; conversion by device is not yet shown. | Measure conversion by device and improve mobile speed and checkout if it lags. |
| 5 | **Refunds are concentrated and spiked in late 2014.** Mr. Fuzzy has the most refunds; the Birthday Sugar Panda has a high rate (~6%) versus the Love Bear (~2%) and Mini Bear (~1%). | Investigate the 2014 spike (likely quality or supplier batch), add quality checks, and track refund rate per product monthly. |
| 6 | **Customers rarely return.** 31,696 customers for 32,313 orders means only ~2% of orders are repeats. | Launch post-purchase emails, loyalty discounts and gift reminders. |
| 7 | **Baskets are small.** About 1.24 items per order. | Offer bundles, checkout add-ons and a free-shipping threshold to raise AOV. |

## ▶️ How to Reproduce

1. Clone the repository
   ```bash
   git clone https://github.com/<your-username>/<your-repo>.git
   ```
2. Create a MySQL schema and import the six CSV files from `data/`.
3. Run `sql/01_data_cleaning.sql` to fix column names and convert dates.
4. Run `sql/02_business_analysis.sql` to reproduce the ten results.
5. Open `dashboard/maven_fuzzy_factory.pbix` in Power BI Desktop and refresh the data source if needed.

> Update the file paths in the `LOAD DATA LOCAL INFILE` statements to match your machine.

## ⚠️ Limitations

- The data has no product category field, so product name is used as the product type.
- Conversion by device and channel, and refund rate by product, should be confirmed with additional queries.
- Blank UTM fields (shown as `unknown` in SQL) are assumed to be direct or organic traffic.
- March 2015 revenue ($78.9K) and the final sessions drop look like an incomplete month, so it should not be read as a decline.
- Some refund figures in the insights are read from dashboard charts and are approximate.

## 👤 Author

**[Your Name]**
Data Analyst | SQL • Power BI • Excel • Python

🔗 [LinkedIn](https://www.linkedin.com/in/your-profile) · 🐦 [X / Twitter](https://x.com/your-handle) · 💻 [GitHub](https://github.com/your-username)

Built as part of the **AnalystLab Africa Experience Lab** internship programme.

`#AnalystLabAfrica` `#DataAnalytics` `#SQL` `#PowerBI`
