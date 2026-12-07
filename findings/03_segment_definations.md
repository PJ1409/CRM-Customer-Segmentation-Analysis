# Customer Segments — Definitions & Campaign Recommendations

**For:** Marketing | **From:** openlion711 | **Milestone 4**

You asked for groups you can actually run campaigns against. Below are **four campaign segments**
built from Recency + Frequency (Monetary used to size, not to split — see rationale at the bottom),
plus **two flagged populations** that aren't good campaign targets, for different reasons.

## Segment summary

| Segment | Customers | % of base | % of revenue | Avg. days since last order | Avg. orders | Avg. spend | Status |
|---|---|---|---|---|---|---|---|
| **Champions** | 1,096 | 11.0% | **27.6%** | 13 | 9.5 | ₹71,180 | ✅ Campaign target |
| **Loyal / Core Repeat** | 1,587 | 15.9% | 20.6% | 23 | 5.0 | ₹36,814 | ✅ Campaign target |
| **One-Time Buyers** | 4,679 | 46.8% | 12.4% | 48 | 1.0 | ₹7,479 | ✅ Campaign target |
| **At-Risk Repeat** | 814 | 8.1% | 9.4% | 63 | 4.3 | ₹32,728 | ✅ Campaign target |
| Hyper-Frequency (Review) | 262 | 2.6% | 30.0% | 8 | 42.9 | ₹323,607 | ⚠️ Ops/fraud review |
| Never Purchased | 1,562 | 15.6% | 0.0% | — | 0 | ₹0 | 🔲 Activation gap, not RFM |
| **Total** | **10,000** | **100%** | **100%** | | | | |

**Read this table first:** Champions + Loyal/Core Repeat are 27% of customers but 48% of revenue.
One-Time Buyers are the biggest group by far (46.8%) but the smallest per-customer contributor.

## The four campaign segments

### 1. Champions
**1,096 customers · 11.0% of base · 27.6% of revenue**
- Bought recently (avg. 13 days ago) **and** often (avg. 9.5 orders) averaging ₹71,180 lifetime spend
- Our best organically-behaving customers: proven, frequent, still active
- **Campaign angle:** early access to new drops, a loyalty tier, or a referral push. They're already sold on us — the ask is to deepen the relationship, not win them back.

### 2. Loyal / Core Repeat
**1,587 customers · 15.9% of base · 20.6% of revenue**
- Genuine repeat buyers (avg. 5 orders), still reasonably active (avg. 23 days since last order)
- Haven't hit Champion-level frequency or recency — the steady, dependable core of the business
- **Campaign angle:** cross-sell/upsell to nudge them toward Champion territory, or a modest loyalty incentive to tighten their buying cadence.

### 3. At-Risk Repeat
**814 customers · 8.1% of base · 9.4% of revenue**
- Proven repeat buyers (avg. 4.3 orders, avg. ₹32,728 spend — comparable to Loyal) who've gone quiet (avg. 63 days since last order)
- They've shown they'll buy more than once; they've just stopped
- **Campaign angle:** a time-limited win-back offer, good odds of recovering revenue that's about to be lost, rather than subsidizing a purchase that would've happened anyway.

### 4. One-Time Buyers
**4,679 customers · 46.8% of base · 12.4% of revenue**
- Nearly half the base — the reason "average customer spend" is misleading — one order each, median spend just ₹4,598
- **Campaign angle:** a targeted second-purchase incentive soon after the first order. Too large and low-value per person to discount heavily across the board, but converting even a modest share into repeat buyers is probably the highest-leverage move available.

## Two populations to know about, not to campaign on yet

| Population | Size | Why it's flagged | Recommendation |
|---|---|---|---|
| **Never Purchased** | 1,562 (15.6%) | Signed up, never bought anything — no purchase behavior to score, so it isn't an RFM segment | Hand off to whoever owns onboarding/lifecycle email — this is an activation problem, not a targeting one |
| **Hyper-Frequency (Review)** | 262 (2.6%) | Ordering every 2-3 days, continuously, for three straight months (avg. 43 orders, avg. ₹323,607 spend) — the single largest revenue share of any group here | **Hand this list to ops/finance before including them in any campaign or revenue projection.** Pattern doesn't read like an individual shopper — more likely wholesale/reseller accounts or a data/fraud issue. If legitimate B2B, it needs account management, not a marketing campaign; if not legitimate, it's currently inflating the revenue picture. |

## Why four segments

- Recency and Monetary split cleanly into quintiles; Frequency doesn't (55% of buyers ordered exactly once) — so it's scored as "one-time" plus four repeat tiers
- Frequency and Monetary move almost together in this data (r = 0.97), so segments are built on **Recency + Frequency**, with Monetary used to size each group rather than as a third independent cut
- A 5×5×5 quintile grid would produce up to 125 cells — far more than Marketing can build distinct campaigns against