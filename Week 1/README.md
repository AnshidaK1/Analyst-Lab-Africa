# Analyst Lab Africa
# AnalystLab Africa
# Airbnb Market Performance and Listing Insights Dashboard

AnalystLab Africa Experience Lab, Week 1, Track A (Data Analytics)

An interactive Power BI dashboard on Airbnb listings and reviews across 10 cities, with SQL validation of every key figure.

## Business problem

Stakeholders need to compare listing distribution, advertised prices, host indicators and review activity across cities, using data that has currency differences and missing values.

## Data

| File | Rows | Notes |
|---|---|---|
| Listings.csv | 279,712 | Listing, host, price, location, property attributes |
| Reviews.csv | 5,373,143 | listing_id, review_id, date, reviewer_id |

Raw files are **not included** in this repository because of size. Obtain them from the AnalystLab Africa programme and place them in `data/`.

## Tools

MySQL and MySQL Workbench (loading, profiling, validation), Power BI Desktop with Power Query and DAX (model and dashboard). No Excel was used.

## Repository structure

```
airbnb-project/
├── dashboard/      Power BI file (.pbix)
├── scripts/        validation_queries.sql
├── screenshots/    dashboard pages
├── validation/     MySQL result screenshots
├── docs/           data quality, KPI sheet, validation, executive summary
└── README.md
```

## How to reproduce

1. Create a MySQL database and import `Listings.csv` as `listings` and `Reviews.csv` as `reviews`.
2. Run `scripts/validation_queries.sql` and compare results with `docs/02_Validation_Evidence.md`.
3. Open `dashboard/*.pbix` in Power BI Desktop, update the data source paths, and refresh.
4. Exchange rates: see `ExchangeRates` table and the source and date in the Data Quality Assessment.

## Data model

- `listings` (1) to `reviews` (many) on `listing_id`, single direction.
- `ExchangeRates` joined on currency to derive `Price_USD`.

## Dashboard pages

1. **Airbnb Market Overview:** total listings, cities, distribution by city, room type and property type.
2. **Pricing and Property Analysis:** median price (USD) by city,median price (USD) by property type ,median price (USD) by room type, capacity and bedrooms.
3. **Host Performance Analysis:** hosts, response and acceptance rates, Superhost, verification, listing growth by year.
4. **Review Activity and Listing Scores:** review volume over time and by city, score comparisons, review volume vs rating.

Slicers: city, room type, property type (and district on selected pages).

## Methodology and key decisions

- Prices are in local currencies. Cross-city comparison uses **Median Price (USD)** with a documented exchange rate. Averages by currency are shown only within each currency.
- 113 non-positive prices excluded through `price_clean`.
- Blank values imported as 0 (host rates, review rating) were converted to NULL.
- 160 repeated `review_id` values investigated: (listing_id, review_id) pairs are unique, so no records were deleted.
- Host IDs are not displayed, for privacy.

## Validation

All core counts match between MySQL and Power BI (listings 279,712; reviews 5,373,143; listings with reviews 193,556; orphan reviews 0). Details in `docs/02_Validation_Evidence.md`.

## Limitations

- Advertised price is not revenue, profit or occupancy.
- Review activity is not guest satisfaction. No review text is available.
- Exchange rates are fixed, not time-matched.
- District is missing for about 87% of listings.
- Findings are associations, not causal.

## Documents

- `docs/01_Data_Quality_Assessment.md`
- `docs/02_Validation_Evidence.md`
- `docs/03_KPI_Definition_Sheet.md`
- `docs/04_Executive_Summary.md`

## Project Files

[Click here to view Google Drive File](https://drive.google.com/drive/folders/147kTsoBIHnHkHOT-_1tVjJ8DocDcdFj9?usp=sharing)


## Attribution

Dataset supplied by AnalystLab Africa (Airbnb Listings and Reviews Dataset). Exchange rates:entered manually into the Power BI model as a DAX table (ExchangeRates, units per 1 EUR). Documentation drafted with assistance from Claude (Anthropic) and verified by the author.



## Author

Anshida K, AnalystLab Africa Experience Lab intern. #AnalystLabAfrica

