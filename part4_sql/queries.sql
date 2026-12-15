-- Q1_Basic_Select
SELECT symbol, date, close_price AS closing_price
    FROM prices_daily
    WHERE symbol = 'BTC'
    ORDER BY date DESC
    LIMIT 10;

-- Q2_Distinct
SELECT DISTINCT category
    FROM coins;

-- Q3_Source_Analysis
SELECT source,
           COUNT(*) AS total_posts,
           AVG(is_bot)*100 AS bot_percentage,
           AVG(compound) AS average_sentiment
    FROM posts_scored
    GROUP BY source
    ORDER BY total_posts DESC;

-- Q4_Trusted_Days
SELECT symbol, COUNT(*) AS trusted_days
    FROM daily_sentiment
    WHERE n_posts >= 3
    GROUP BY symbol
    HAVING COUNT(*) >= 30
    ORDER BY trusted_days DESC;

-- Q5_Inner_Join
SELECT p.symbol, p.date,
           p.close_price, s.sentiment
    FROM prices_daily p
    INNER JOIN daily_sentiment s
    ON p.symbol = s.symbol
    AND p.day_no = s.day_no
    LIMIT 10;

-- Q6_Left_Join
SELECT p.symbol, p.date,
           p.close_price, s.sentiment
    FROM prices_daily p
    LEFT JOIN daily_sentiment s
    ON p.symbol = s.symbol
    AND p.day_no = s.day_no
    WHERE s.symbol IS NULL
    LIMIT 10;

-- Q7_Worst_Price_Falls
WITH previous_prices AS (
        SELECT symbol, date, day_no, close_price,
        LAG(close_price) OVER (
            PARTITION BY symbol ORDER BY day_no
        ) AS prev_close,
        LAG(day_no) OVER (
            PARTITION BY symbol ORDER BY day_no
        ) AS prev_day
        FROM prices_daily
    )
    SELECT symbol, date,
           100.0*(close_price/prev_close-1) AS return_pct
    FROM previous_prices
    WHERE day_no = prev_day + 1
      AND prev_close > 0
    ORDER BY return_pct
    LIMIT 10;

-- Q8_Moving_Average
WITH moving AS (
        SELECT symbol, date, sentiment,
        AVG(sentiment) OVER (
            PARTITION BY symbol ORDER BY day_no
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ) AS moving_avg
        FROM daily_sentiment
    )
    SELECT *
    FROM moving
    WHERE date BETWEEN '2025-10-20' AND '2025-10-31'
    ORDER BY symbol, date;

-- Q9_Top_Sentiment_Days
WITH ranked AS (
        SELECT symbol, date, sentiment,
        ROW_NUMBER() OVER (
            PARTITION BY symbol
            ORDER BY sentiment DESC, day_no
        ) AS rank_no
        FROM daily_sentiment
        WHERE n_posts >= 3
          AND sentiment IS NOT NULL
    )
    SELECT *
    FROM ranked
    WHERE rank_no <= 2
    ORDER BY symbol, rank_no;

-- Q10_Sentiment_Quintiles
WITH panel AS (
    SELECT s.symbol, s.day_no, s.sentiment,
           (n.close_price/p.close_price-1.0) AS next_ret
    FROM daily_sentiment s
    INNER JOIN prices_daily p
        ON s.symbol = p.symbol
        AND s.day_no = p.day_no
    INNER JOIN prices_daily n
        ON p.symbol = n.symbol
        AND n.day_no = p.day_no + 1
    WHERE s.n_posts >= 3
      AND s.sentiment IS NOT NULL
      AND p.close_price > 0
      AND n.close_price > 0
)

, ranked AS (
    SELECT *,
    NTILE(5) OVER (
        ORDER BY sentiment, symbol, day_no
    ) AS quintile
    FROM panel
)
SELECT quintile,
       COUNT(*) AS total_days,
       AVG(sentiment) AS mean_sentiment,
       AVG(next_ret)*10000 AS return_bps,
       AVG(CASE WHEN next_ret > 0
           THEN 1.0 ELSE 0.0 END)*100 AS up_days_pct
FROM ranked
GROUP BY quintile
ORDER BY quintile;

-- Q11_Correlation_Inputs
WITH panel AS (
    SELECT s.symbol, s.day_no, s.sentiment,
           (n.close_price/p.close_price-1.0) AS next_ret
    FROM daily_sentiment s
    INNER JOIN prices_daily p
        ON s.symbol = p.symbol
        AND s.day_no = p.day_no
    INNER JOIN prices_daily n
        ON p.symbol = n.symbol
        AND n.day_no = p.day_no + 1
    WHERE s.n_posts >= 3
      AND s.sentiment IS NOT NULL
      AND p.close_price > 0
      AND n.close_price > 0
)

, paired AS (
    SELECT a.*,
           p.close_price/b.close_price-1.0 AS today_ret
    FROM panel a
    INNER JOIN prices_daily p
        ON a.symbol = p.symbol
        AND a.day_no = p.day_no
    INNER JOIN prices_daily b
        ON a.symbol = b.symbol
        AND b.day_no = a.day_no - 1
    WHERE b.close_price > 0
)
SELECT COUNT(*) AS n,
       AVG(sentiment) AS mx,
       AVG(sentiment*sentiment) AS mx2,
       AVG(next_ret) AS my,
       AVG(next_ret*next_ret) AS my2,
       AVG(sentiment*next_ret) AS mxy,
       AVG(today_ret) AS mz,
       AVG(today_ret*today_ret) AS mz2,
       AVG(sentiment*today_ret) AS mxz
FROM paired;

-- Q12_Bot_Impact
SELECT symbol,
       AVG(compound) AS all_sentiment,
       AVG(CASE WHEN is_bot = 0
           THEN compound END) AS human_sentiment,
       AVG(is_bot)*100 AS bot_pct
FROM posts_scored
GROUP BY symbol
ORDER BY symbol;

-- Q13_Volatility_Analysis
WITH panel AS (
    SELECT s.symbol, s.day_no, s.sentiment,
           (n.close_price/p.close_price-1.0) AS next_ret
    FROM daily_sentiment s
    INNER JOIN prices_daily p
        ON s.symbol = p.symbol
        AND s.day_no = p.day_no
    INNER JOIN prices_daily n
        ON p.symbol = n.symbol
        AND n.day_no = p.day_no + 1
    WHERE s.n_posts >= 3
      AND s.sentiment IS NOT NULL
      AND p.close_price > 0
      AND n.close_price > 0
)

, regimes AS (
    SELECT a.*,
    NTILE(3) OVER (
        ORDER BY p.vol_30, a.symbol, a.day_no
    ) AS volatility_group
    FROM panel a
    INNER JOIN prices_daily p
        ON a.symbol = p.symbol
        AND a.day_no = p.day_no
    WHERE p.vol_30 IS NOT NULL
)
SELECT volatility_group,
       CASE WHEN sentiment > 0 THEN 'Positive'
            ELSE 'Negative' END AS mood,
       COUNT(*) AS total_days,
       AVG(next_ret)*10000 AS return_bps
FROM regimes
WHERE sentiment <> 0
GROUP BY volatility_group, mood
ORDER BY volatility_group, mood;

