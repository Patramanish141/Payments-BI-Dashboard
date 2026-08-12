# Payments BI Dashboard

An interactive Power BI dashboard analyzing 250,000 UPI (digital payments)
transactions from 2024 — built to surface the kind of business metrics a
payments company's analytics team would track daily: volume trends,
transaction mix, bank reliability, geographic distribution, usage patterns,
and fraud signals.

## Demo

![Payments Analytics Dashboard](screenshots/dashboard.png)

## Why this project

Following advice from an alumnus working in payments analytics, this
project was built to demonstrate the specific skill combination a
Business/Data Analyst role tests for: writing SQL to derive metrics from
raw transaction data, and turning those metrics into a dashboard a
non-technical stakeholder can actually read and act on.

## Dataset

250,000 simulated UPI transactions covering all of 2024, including
transaction type (P2P/P2M/Bill Payment/Recharge), merchant category,
amount, status (success/failure), sender/receiver bank, sender state,
device and network type, and a fraud flag.

## How it was built

1. **`sql/queries.sql`** — 12 SQL queries against a SQLite database
   (`data/upi_transactions.db`) covering:
   - Monthly transaction volume & value trend
   - Success vs. failure rate, and success rate broken down by bank
   - Bank-wise market share
   - State-wise transaction distribution
   - Transaction type mix (P2P / P2M / Bill Payment / Recharge)
   - Merchant category breakdown
   - Peak transaction hours
   - Weekday vs. weekend behavior
   - Fraud rate by merchant category, and by device/network type
   - Age-group spending behavior

2. **`data/powerbi_csv/`** — each query's output exported as a CSV,
   used as the data source for the dashboard (Power BI's native SQLite
   connector requires an ODBC driver not available in this setup, so
   query outputs were exported directly instead).

3. **`dashboard/payments_dashboard.pbix`** — the Power BI report itself,
   containing 6 visuals:
   - **Monthly Transaction Volume Trend** — line chart showing volume
     across 2024
   - **Transaction Type Mix** — donut chart (P2P leads at 45%, P2M close
     behind at 35%)
   - **Transaction Volume by Hour of Day** — column chart showing peak
     usage hours
   - **Fraud Rate by Merchant Category** — column chart, Transport and
     Education showing the highest fraud rates
   - **Success Rate by Bank** — bar chart, sorted, revealing Yes Bank
     and ICICI trailing other banks in reliability
   - **Top States by Transaction Volume** — bar chart led by Maharashtra

## Key insights

- **P2P (45%) and P2M (35%) dominate transaction volume**, with Bill
  Payment (15%) and Recharge (5%) making up the rest.
- **Success rate varies meaningfully by bank** — HDFC and PNB lead at
  ~95%+, while Yes Bank and ICICI trail closer to 94.4-94.9%, worth
  flagging as a potential integration or reliability issue.
- **Transaction volume follows a clear daily rhythm**, rising through
  the morning and peaking in the evening hours.
- **Fraud rate is highest in Transport and Education categories**,
  and lowest in Utilities — a pattern worth investigating further for
  targeted fraud controls.
- **Maharashtra leads state-wise transaction volume** by a clear margin,
  followed by Uttar Pradesh and Karnataka.

## Exploring it

`data/upi_transactions.db` is a SQLite database — open it in any SQLite
client (e.g. DB Browser for SQLite) and run the queries in
`sql/queries.sql` to see the metrics behind each dashboard visual.

To view the dashboard itself, open `dashboard/payments_dashboard.pbix`
in Power BI Desktop.

## Known limitations

- Each chart in the dashboard pulls from a separately-imported CSV
  (one per query), so the visuals aren't cross-filterable via a single
  slicer — that would require rebuilding the report on the raw
  transaction-level table with proper relationships. Kept as
  independent summary tables here to keep the SQL/dashboard mapping
  clear and simple to explain.
- Dataset is synthetic, not real PhonePe/NPCI production data.

## Possible extensions

- Rebuild on raw transaction-level data with proper table relationships
  to support cross-filtering slicers (e.g. filter all charts by month
  or transaction type at once)
- Add month-over-month growth measures using DAX
- Publish to Power BI Service for a live, shareable dashboard link
