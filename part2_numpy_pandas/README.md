# CryptoWatch Part 2 — NumPy & Pandas


## Run offline
Install dependencies with `pip install -r requirements.txt` (once, before offline use). Open `cryptowatch_part2.ipynb` in Jupyter from this folder and Run All. All five input CSVs and helpers are local. Four output CSVs are written to `exports/`.

## Data note
Synthetic frozen snapshot, seed 42, 2025-01-01 to 2026-06-30. Not real market history or investment advice.

## Cleaning decisions and results
Normalize ticker case, spaces and -USD suffix; parse both date formats before keeping the last duplicate. Reject invalid dates or nonpositive/missing OHLC. Rescale OHLC by 100 or 1000 if close exceeds 20 times coin median and corrected close is within 0.3–3 times median; otherwise reject. Swap inverted high/low. Remove zero-volume or unchanged-close rows; retain missing volume as unknown (34 raw blanks). Compare unchanged close against previous chronological row before stale removal.

Raw prices 4341; invalid 0; duplicates 30; rescaled 5; uncorrectable 0; swapped 8; stale 11; clean 4300. Part 1 had 29 duplicates and 4301 clean rows because it deduplicated raw date strings. Part 2 normalizes dates first, preventing a duplicate calendar key. Part 1 sorted raw date strings before calculating returns (4100); chronological calendar yields 4233 valid returns. Missing days ADA 11, BNB 9, BTC 8, DOGE 8, ETH 8, LINK 9, SOL 11, XRP 4.

Normalize post source/language; parse UTC timestamps; parse K engagement as thousands, retain missing values. Keep first exact ID; discard matching normalized text and coin set within 15 minutes of preceding matching post (including discarded copies). Flag age <60 days and followers <150; score English only using copied Part 1 lexicon and modifiers. Blank mentions become MARKET. Exact duplicates 501; invalid timestamps 12; near duplicates 977; cleaned posts 32414; bot-like 3747; English 27556. Labels positive 10656, neutral 8789, negative 8111. Post and label assertions match Part 1.

## Calendar and features
Left merge validated one-to-one on symbol/date; 4368 rows. Missing days remain NaN. Returns use consecutive calendar days only; rolling standard deviations require 7/30 valid returns. Correlation uses complete return days. Daily human sentiment includes counts, mean compound and positive/negative shares; compare bot-inclusive and early/late means. Market-wide index counts each human English post once. Trusted sentiment requires at least 3 human posts; reduces single-post noise but loses sparse observations. Lag features use trusted sentiment; next-day and next-three-day returns are targets, not predictors. Full-sample volatility quantiles are descriptive only and should not be used as prospective predictors. Calendar spacing, lag equality, missing-return and row-count assertions passed.

## SQL exports
coins: 8; prices_daily: 4300; daily_sentiment: 4245; posts_scored: 28081. MARKET is excluded from coin SQL exports. No three-post filter is applied to daily_sentiment export.
## Export files

The exports folder contains four CSV files
for SQL analysis in Part 3:

- coins.csv
- prices_daily.csv
- daily_sentiment.csv
- posts_scored.csv
