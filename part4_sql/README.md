
# CryptoWatch - Part 4 SQL Analysis

## Tools Used
- Python
- SQLite (sqlite3)
- Pandas
- NumPy
- Google Colab

## Execution Order
1. Prepare CSV files from Part 2.
2. Execute schema.sql.
3. Load all four CSV tables.
4. Execute queries.sql.
5. Validate results using Pandas.

## Database Design
Primary keys prevent duplicate records.
Foreign keys connect all tables to coins.
Price columns were renamed to avoid reserved words.
Day numbers support consecutive-day joins.
Simple returns are used in SQL and Pandas.

## Data Preparation
Four CSV files were obtained from Part 2.
Missing day numbers were derived from dates.
Bot flags were converted to integers.
All-post counts were calculated from scored posts.

## Join Explanation
INNER JOIN selects matching price and sentiment days.
LEFT JOIN identifies price days without sentiment records.

## Limitations
The dataset is synthetic.
Intraday timestamps are unavailable.
Suspicious extreme price movements remain.
Moving averages use available observations.
Correlation does not establish causation.

## Query Results

### Q1_Basic_Select
```
symbol       date  closing_price
   BTC 2026-06-30   41076.766834
   BTC 2026-06-29   42686.631176
   BTC 2026-06-28   42034.165758
   BTC 2026-06-27   41857.111042
   BTC 2026-06-26   41656.221971
   BTC 2026-06-25   42428.591801
   BTC 2026-06-24   43030.244865
   BTC 2026-06-23   44265.047330
   BTC 2026-06-22   45393.851840
   BTC 2026-06-21   45432.760588
```

### Q2_Distinct
```
category
  Layer1
Exchange
Payments
    Meme
  Oracle
```

### Q3_Source_Analysis
```
  source  total_posts  bot_percentage  average_sentiment
 twitter        12917       13.710614           0.080855
  reddit         6156        1.169591          -0.025196
telegram         5326       30.567030           0.211157
    news         3682        1.113525          -0.018465
```

### Q4_Trusted_Days
```
symbol  trusted_days
   BTC           545
   ETH           536
   SOL           473
  DOGE           465
   XRP           458
   BNB           342
   ADA           312
  LINK           257
```

### Q5_Inner_Join
```
symbol       date  close_price  sentiment
   ADA 2025-01-01     0.460096  -0.409524
   ADA 2025-01-02     0.441506   0.000000
   ADA 2025-01-03     0.435942  -0.083333
   ADA 2025-01-04     0.425041  -0.311905
   ADA 2025-01-05     0.392576  -0.083333
   ADA 2025-01-06     0.405854  -0.634524
   ADA 2025-01-07     0.389180  -0.380442
   ADA 2025-01-08     0.382777  -0.229167
   ADA 2025-01-09     0.380971   0.214286
   ADA 2025-01-10     0.366619  -0.355556
```

### Q6_Left_Join
```
symbol       date  close_price sentiment
   ADA 2025-01-11     0.381288      None
   ADA 2025-02-06     0.421420      None
   ADA 2025-02-20     0.498958      None
   ADA 2025-03-04     0.485985      None
   ADA 2025-03-13     0.425253      None
   ADA 2025-05-02     0.229190      None
   ADA 2025-06-08     0.236015      None
   ADA 2025-06-25     0.215102      None
   ADA 2025-06-27     0.218009      None
   ADA 2025-07-15     0.237029      None
```

### Q7_Worst_Price_Falls
```
symbol       date  return_pct
   BNB 2025-05-01  -99.901019
   XRP 2026-04-26  -99.898517
  DOGE 2025-11-16  -18.698496
  DOGE 2025-11-02  -18.399451
   XRP 2025-11-02  -15.149219
  DOGE 2025-10-29  -14.646444
  LINK 2026-05-20  -14.488991
   XRP 2025-10-31  -13.334691
   XRP 2025-11-03  -13.181471
   ADA 2025-11-01  -13.027832
```

### Q8_Moving_Average
```
symbol       date  sentiment  moving_avg
   ADA 2025-10-21  -0.055000   -0.105681
   ADA 2025-10-22  -0.577381   -0.192926
   ADA 2025-10-23   0.330357   -0.103002
   ADA 2025-10-24   0.000000   -0.068309
   ADA 2025-10-25   0.200000    0.056854
   ADA 2025-10-26   0.571429    0.067058
   ADA 2025-10-27  -0.150000    0.045629
   ADA 2025-10-28  -0.500000   -0.017942
   ADA 2025-10-29   0.100000    0.078827
   ADA 2025-10-30  -0.512500   -0.041582
   ADA 2025-10-31   0.000000   -0.041582
   BNB 2025-10-20  -0.314286   -0.279369
   BNB 2025-10-21  -0.253869   -0.315636
   BNB 2025-10-22  -0.400000   -0.339683
   BNB 2025-10-23   0.000000   -0.288024
   BNB 2025-10-24   0.401361   -0.187603
   BNB 2025-10-25   0.020000   -0.149542
   BNB 2025-10-26  -0.200000   -0.106685
   BNB 2025-10-27   0.347619   -0.012127
   BNB 2025-10-28   0.388889    0.079695
   BNB 2025-10-29   0.312500    0.181481
   BNB 2025-10-30   0.312500    0.226124
   BNB 2025-10-31  -0.285714    0.127971
   BTC 2025-10-20   0.259365    0.125993
   BTC 2025-10-21   0.122059    0.137031
   BTC 2025-10-22  -0.046970    0.122243
   BTC 2025-10-23  -0.280669    0.037362
   BTC 2025-10-24  -0.157143   -0.008853
   BTC 2025-10-25  -0.242347   -0.029337
   BTC 2025-10-26  -0.242602   -0.084044
   BTC 2025-10-27   0.008929   -0.119820
   BTC 2025-10-28  -0.174603   -0.162201
   BTC 2025-10-29  -0.126020   -0.173494
   BTC 2025-10-30  -0.036153   -0.138563
   BTC 2025-10-31  -0.330635   -0.163347
  DOGE 2025-10-20  -0.008929    0.029676
  DOGE 2025-10-21  -0.369048   -0.050800
  DOGE 2025-10-22  -0.194444   -0.084530
  DOGE 2025-10-23  -0.082540   -0.132036
  DOGE 2025-10-24  -0.125000   -0.157001
  DOGE 2025-10-25   0.250000   -0.091525
  DOGE 2025-10-26  -0.350000   -0.125709
  DOGE 2025-10-27   0.077143   -0.113413
  DOGE 2025-10-28   0.114286   -0.044365
  DOGE 2025-10-29   0.191786    0.010811
  DOGE 2025-10-30  -0.267544   -0.015619
  DOGE 2025-10-31  -0.484014   -0.066906
   ETH 2025-10-20   0.164286   -0.014677
   ETH 2025-10-21   0.021569    0.005460
   ETH 2025-10-22  -0.010606    0.005079
   ETH 2025-10-23  -0.015731   -0.013932
   ETH 2025-10-24  -0.129167   -0.030401
   ETH 2025-10-25   0.023810    0.013987
   ETH 2025-10-26  -0.375000   -0.045834
   ETH 2025-10-27  -0.378125   -0.123322
   ETH 2025-10-28   0.120879   -0.109134
   ETH 2025-10-29   0.010204   -0.106161
   ETH 2025-10-30  -0.087500   -0.116414
   ETH 2025-10-31   0.185000   -0.071533
  LINK 2025-10-20   0.350000    0.108631
  LINK 2025-10-21   0.000000    0.072917
  LINK 2025-10-22   0.000000    0.072917
  LINK 2025-10-23   0.166667    0.079762
  LINK 2025-10-24   0.000000    0.079762
  LINK 2025-10-25   0.067857    0.178741
  LINK 2025-10-26   0.142857    0.103912
  LINK 2025-10-27  -0.083333    0.042007
  LINK 2025-10-28  -0.285714    0.001190
  LINK 2025-10-29  -0.267857   -0.037075
  LINK 2025-10-30  -0.341667   -0.109694
   SOL 2025-10-20  -0.161607   -0.197944
   SOL 2025-10-21  -0.034375   -0.214759
   SOL 2025-10-22  -0.223810   -0.277344
   SOL 2025-10-23   0.047619   -0.231326
   SOL 2025-10-24   0.166667   -0.146972
   SOL 2025-10-25   0.341667   -0.041190
   SOL 2025-10-26   0.225000    0.051594
   SOL 2025-10-27   0.062500    0.083610
   SOL 2025-10-28  -0.008333    0.087330
   SOL 2025-10-29  -0.262879    0.081749
   SOL 2025-10-30  -0.500000    0.003517
   SOL 2025-10-31   0.038492   -0.014793
   XRP 2025-10-20  -0.207937   -0.182129
   XRP 2025-10-21   0.288151   -0.099638
   XRP 2025-10-22   0.367857   -0.047087
   XRP 2025-10-23   0.150000   -0.014434
   XRP 2025-10-24   0.000000   -0.012520
   XRP 2025-10-25   0.190476    0.055507
   XRP 2025-10-26  -0.185204    0.086192
   XRP 2025-10-27   0.099490    0.130110
   XRP 2025-10-28   0.191667    0.116327
   XRP 2025-10-29   0.291667    0.105442
   XRP 2025-10-30  -0.669643   -0.011650
   XRP 2025-10-31  -0.213333   -0.042126
```

### Q9_Top_Sentiment_Days
```
symbol       date  sentiment  rank_no
   ADA 2025-07-11   0.563889        1
   ADA 2025-09-10   0.562202        2
   BNB 2026-06-18   0.550325        1
   BNB 2025-05-24   0.546032        2
   BTC 2026-01-04   0.477057        1
   BTC 2026-03-27   0.461310        2
  DOGE 2026-06-02   0.608631        1
  DOGE 2025-07-02   0.562899        2
   ETH 2025-09-15   0.554592        1
   ETH 2026-06-02   0.483095        2
  LINK 2025-01-24   0.628385        1
  LINK 2025-11-14   0.589286        2
   SOL 2025-12-29   0.607143        1
   SOL 2025-11-15   0.546825        2
   XRP 2025-01-15   0.571429        1
   XRP 2025-11-11   0.557143        2
```

### Q10_Sentiment_Quintiles
```
 quintile  total_days  mean_sentiment  return_bps  up_days_pct
        1         658       -0.349545   -3.767243    49.088146
        2         657       -0.154188  -34.794468    43.531202
        3         657       -0.022780  -20.246922    49.010654
        4         657        0.106179   33.185729    56.012177
        5         657        0.299631   25.704765    52.968037
```

### Q11_Correlation_Inputs
```
   n        mx     mx2       my      my2      mxy       mz        mz2       mxz
3237 -0.023652 0.05392 0.000097 0.001754 0.000311 0.629191 640.127112 -0.027625
```

### Q12_Bot_Impact
```
symbol  all_sentiment  human_sentiment   bot_pct
   ADA       0.217933        -0.043158 32.305845
   BNB      -0.024004        -0.024550  1.117616
   BTC      -0.007950        -0.007529  0.989368
  DOGE       0.273490        -0.030353 38.105089
   ETH      -0.036646        -0.035836  1.055046
  LINK      -0.018183        -0.019112  1.813110
   SOL       0.122795        -0.021180 18.431264
   XRP      -0.029214        -0.028396  1.409496
```

### Q13_Volatility_Analysis
```
 volatility_group     mood  total_days  return_bps
                1 Negative         366  -21.475711
                1 Positive         323   17.077496
                2 Negative         373  -14.567992
                2 Positive         303    9.884862
                3 Negative         368  -11.992350
                3 Positive         307   62.138511
```

## Cross-check Results
SQL rows: 3237
Pandas rows: 3237
Same-day correlation: -0.002181
Next-day correlation: 0.032330
Cross-check: PASSED

## Management Summary

The CryptoWatch analysis examined whether social media
sentiment can predict cryptocurrency price movements
across eight cryptocurrencies.

Across 3,237 matched coin-days, the same-day correlation
was -0.0022 and the next-day correlation was 0.0323.
These results indicate very weak linear relationships
and limited predictive power.

Positive sentiment groups generally recorded better
next-day returns. The fourth sentiment quintile recorded
an average next-day return of approximately 0.33%.

Bot activity was a major data quality concern.
DOGE, ADA and SOL showed substantial differences
between human-only and all-post sentiment.
DOGE recorded approximately 38.11% suspected bot activity.

Suspicious price movements of nearly 99.9% could
distort the statistical results. Missing intraday
timestamps, synthetic data, small subgroup samples
and multiple analytical choices further limit
the reliability of the findings.

Management should use sentiment as a supplementary
monitoring indicator rather than a standalone trading
signal. Bot filtering, price validation and independent
real-world testing are recommended.

SQL and Pandas produced matching correlations and
row counts, confirming computational consistency.
## Reproducibility Note

The SQL analysis uses SQLite and the four CSV
datasets exported from Part 2. Matching SQL
and Pandas results confirm computational
consistency, but not predictive reliability.
