# CryptoWatch Part 3 - Visualization and EDA

## Objective
Analyze cryptocurrency sentiment and returns using synthetic data.

## Installation
pip install -r requirements.txt

## How to Run
Open cryptowatch_part3.ipynb in Google Colab.
Keep the input CSV files in the data folder.
Restart the runtime and run all cells.

## Analysis
- Data profiling and visualization
- Outlier and skewness analysis
- Lead-lag correlation
- Bootstrap confidence intervals
- Permutation testing
- Sensitivity analysis
- Volatility regimes
- Rolling correlation

## Key Findings
Same-day correlation: 0.2424
Next-day correlation: 0.0481
Sentiment has limited predictive power.

## Limitations
Synthetic data, small samples, multiple testing,
regime dependence and correlation without causation.

## Documentation
Chart interpretations, sensitivity tables and
business memo are included in the notebook.

## Reproducibility
Random seed: 42

## Input provenance and scope
`data/raw_prices_daily.csv` is the original price input. `data/prices_daily.csv`, `daily_sentiment.csv` and `posts_scored.csv` are retained Part 2 exports; the notebook rebuilds the price/sentiment panel. Run from this folder. Lag and pooled inference use available sentiment rows; sensitivity baseline uses at least three posts. AI assistance was used for code and documentation review.
Validation completed in Google Colab.
