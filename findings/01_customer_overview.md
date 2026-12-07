# Customer Overview 

## Key numbers

| Metric | Value |
|---|---|
| Total registered customers | 10,000 |
| Customers with ≥1 paid order | 8,438 (84%) |
| Customers who never converted | 1,562 (16%) |
| Data window | Mar 16 – Jun 14 2026 (~3 months) |
| Orders per converted customer | 1 to 168 |
| Spend per converted customer | ₹176 to ~₹13.4 lakh |
| Mean spend | ₹33,522 |
| Median spend | ₹12,091 |
| Mean ÷ median | 2.8× |

## Who shops here

- **10,000 registered customers**, but only **8,438 (84%) have ever placed a paid order** — the remaining **1,562 (16%)** signed up and never converted.
- The order data covers a roughly **3-month window** (Mar 16 – Jun 14), so this is a snapshot of recent behavior, not a full seasonal picture.
- Among converted customers, orders range from a single purchase up to **168 orders** in that window the base is not one uniform group of shoppers.

## How much they spend

- Spend per customer ranges from **~₹176 up to ~₹13.4 lakh**, and the shape is heavily right-skewed.
- **Mean spend (₹33,522) is 2.8× the median (₹12,091)** — a small number of high-spend customers pull the average well above what a typical customer actually spends.

| Buyer type | % of converted customers | Median spend |
|---|---|---|
| One-time buyers | 55% | ~₹4,598 |
| Repeat buyers (2+ orders) | 44% | ~₹40,760 |

"Average customer spend" isn't a useful number on its own — one-time and repeat buyers are close to
two different populations, roughly 9× apart in typical spend.

## What I noticed

The most notable finding is the concentration of spending among a relatively small group of customers. A handful of high-spending customers appear to have a significant impact on overall revenue metrics.
Additionally, the gap between average and median spend suggests that customer value differs substantially across the customer base. This makes the dataset a strong candidate for customer segmentation. In the next milestone, it will be useful to investigate purchase frequency, customer recency, and spending behavior in greater detail to identify meaningful customer groups.

**Next step (milestone 3):** build recency/frequency/spend features per customer, with an explicit
decision on how to treat this high-frequency tail and the never-converted group.

