# RFM Distributions - What They Say About the Business

**For:** Marketing | **From:** openlion711 | **Milestone 3**

## Setup - the decisions behind the numbers

| Decision | Choice | Why |
|---|---|---|
| What counts as an order | `payment_status = 'paid'` only | Consistent with the revenue definition from milestone 2 |
| `analysis_date`  | **2026-06-15** | Day after the latest paid order in the data — fixed for all later milestones |
| Customers who never bought | Frequency = 0, Monetary = 0, Recency = *undefined* | Zeros are real and meaningful; a Recency number would misrepresent them as "lost" |
| Refunds | Not netted out | ~0.37% of revenue — immaterial at this scale |

## The three distributions at a glance

| Feature | Mean | Median | Min | Max | Shape |
|---|---|---|---|---|---|
| **Recency** (days since last order) | 38.8 | 34.5 | 1 | 91 | Roughly flat across the window |
| **Frequency** (paid orders) | 4.5 | 1 | 1 | 168 | Sharp cliff at 1, then a long thin tail |
| **Monetary** (total spend, ₹) | 33,522 | 12,091 | 176 | 1,335,804 | Heavily right-skewed  |

*(n = 8,438 converted customers — the 1,562 who never purchased are excluded from this table since Recency isn't defined for them.)*

## What each shape means

**Recency - flat, not alarming.** Roughly even across the 1–91 day range the dataset covers.
Because the whole dataset only spans ~3 months, "600 days since last order" simply can't happen
here — nobody in this data is "lost" in the year-plus sense. A recency of 90 just means someone
bought once, right at the start of the window, and the window ended before we'd see if they'd
return.

**Frequency — the sharpest cliff in the dataset.**
- 55.4% of converted customers (4,679 of 8,438) ordered **exactly once**
- Then a fast drop-off, with a long thin tail out to 168 orders
- Not gradual decay — a real discontinuity between "bought once" and "bought again," the clearest retention signal here
- Those one-time buyers hold only ~12% of total revenue (milestone 2) despite being over half of converted customers — repeat buyers carry the business

**Monetary — the most skewed of the three.**

| Percentile | Spend |
|---|---|
| 50th (median) | ₹12,091 |
| 75th | ₹37,752 |
| 90th | ₹76,149 |
| 95th | ₹114,464 |
| 99th | ₹315,312 |

Where "high spender" ends and "whale" begins isn't obvious from the shape alone — the 95th/99th
percentiles above are a reasonable place to draw that line, used in milestone 4's segmentation.

**Observation**

### Key Observation
### Key Observation

Customer behaviour is highly uneven across all three RFM dimensions. Frequency shows a sharp concentration at one order, indicating that many customers purchase only once and never become repeat buyers. At the same time, Monetary value is heavily right-skewed, with mean spend noticeably exceeding median spend, suggesting that a relatively small group of high-value customers contributes a disproportionate share of revenue. Recency also exhibits a long tail, meaning a significant number of customers have not purchased for an extended period and may be at risk of churn.

Together, these patterns suggest that the customer base is not homogeneous. There appear to be distinct groups of customers, including one-time buyers, loyal repeat purchasers, high-value spenders, and potentially inactive customers. This makes RFM segmentation a natural next step for identifying and targeting these different customer behaviours more effectively.