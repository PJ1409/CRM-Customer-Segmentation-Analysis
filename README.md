## RFM Customer Segmentation

Author : Pallavi Jagare

Marketing wanted to know who our best customers are and how to split a limited quarterly campaign budget across them. Starting from a production e-commerce Postgres database, I engineered Recency/Frequency/Monetary (RFM) features per customer, scored them with quantile bins, and defined four actionable customer segments — each with a size, a revenue contribution, and a specific campaign recommendation.

## At a glance

| | |
|---|---|
| **Dataset** | 10,000 customers · ~40,000 orders · `ecom` schema, Postgres (Supabase) |
| **Time span** | Mar 16 – Jun 14 2026 (91 days) |
| **Method** | RFM feature engineering + quantile scoring → rule-based segmentation |
| **Output** | 4 campaign-ready segments + 2 flagged populations (fraud/ops review, activation gap) |
| **Headline finding** | Top 27% of customers (by segment) drive **~48% of revenue** |
| **Stack** | Python · pandas · SQLAlchemy · psycopg2 · PostgreSQL · matplotlib · Jupyter |

## The Result
<img width="940" height="510" alt="Customer Segments" src="https://github.com/user-attachments/assets/42ef6ea6-d2aa-4a90-94af-fa006241f814" />

A 2.6% cluster ordering every 2–3 days for three straight months looks like it's driving 30% of
revenue — but it reads more like a fraud/data-quality issue than a segment worth rewarding. It's
carved out and flagged rather than folded into "our best customers." Full reasoning in the
executive summary below.

## Repo structure

| Path | Contents |
|---|---|
| `notebooks/01_exploration.ipynb` | Milestone 2 — first look at customers + orders |
| `notebooks/02_rfm_features.ipynb` | Milestone 3 — build Recency/Frequency/Monetary, describe distributions |
| `notebooks/03_rfm_segments.ipynb` | Milestone 4 — quantile scoring, segment rules, profiling |
| `sql/01_customer_summary.sql` | Per-customer order aggregation (used in notebook 01) |
| `sql/02_rfm_features.sql` | RFM feature query (used in notebook 02) |
| `findings/00_executive_summary.md` | Start here — 3 takeaways + recommendation |
| `findings/01_customer_overview.md` | Who shops here, how much they spend, first-pass observations |
| `findings/02_rfm_distributions.md` | R/F/M distribution shapes and what they say about the business |
| `findings/03_segment_definitions.md` | Segment rules, profiles, campaign recommendations |
| `findings/*.png`, `findings/*.csv` | Charts and the per-customer tables each notebook produced |


## How to reproduce

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
cp .env.example .env   # fill in read-only credentials to the ecom Postgres instance
jupyter notebook
```

- Run the notebooks in order (`01` → `02` → `03`) — each one reads a CSV the previous one wrote to `findings/`.
- `.env` is git-ignored; nothing is hardcoded — credentials come from environment variables via `python-dotenv`.
- **No DB access?** Every notebook is already executed with its real output committed, and the intermediate CSVs (`customer_level_summary.csv`, `rfm_features.csv`, `rfm_segments.csv`) are in `findings/` — the whole analysis is reviewable without a live connection.

## What I'd do next

Right now the RFM window is a single static 3-month snapshot. With another week, I'd:

- **Go rolling, not static.** Re-run the feature build monthly and track how individual customers move between segments — specifically whether the second-purchase campaign aimed at One-Time Buyers actually shifts people into Loyal/Core Repeat.
- **Test the win-back offer, don't assume it.** Measure whether At-Risk Repeat customers who get the offer come back at a meaningfully higher rate than a held-out control.
- **Close the loop on Hyper-Frequency.** Pull shipping addresses, payment methods, and coupon usage for those 262 accounts to confirm whether they're legitimate bulk/wholesale buyers or need a fraud referral — that answer changes how much of the current revenue picture is actually real.
