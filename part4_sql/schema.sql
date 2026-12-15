
DROP TABLE IF EXISTS posts_scored;
DROP TABLE IF EXISTS daily_sentiment;
DROP TABLE IF EXISTS prices_daily;
DROP TABLE IF EXISTS coins;

CREATE TABLE coins (
    symbol VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(100)
);

CREATE TABLE prices_daily (
    symbol VARCHAR(20) NOT NULL,
    date DATE NOT NULL,
    day_no INTEGER NOT NULL,
    open_price REAL,
    high_price REAL,
    low_price REAL,
    close_price REAL,
    volume_usd REAL,
    ret REAL,
    ret_next REAL,
    vol_7 REAL,
    vol_30 REAL,
    PRIMARY KEY (symbol, day_no),
    FOREIGN KEY (symbol) REFERENCES coins(symbol)
);

CREATE TABLE daily_sentiment (
    symbol VARCHAR(20) NOT NULL,
    date DATE NOT NULL,
    day_no INTEGER NOT NULL,
    n_posts INTEGER,
    sentiment REAL,
    share_positive REAL,
    share_negative REAL,
    sentiment_all REAL,
    sentiment_early REAL,
    sentiment_late REAL,
    n_posts_all INTEGER,
    PRIMARY KEY (symbol, day_no),
    FOREIGN KEY (symbol) REFERENCES coins(symbol)
);

CREATE TABLE posts_scored (
    post_id VARCHAR(100) NOT NULL,
    symbol VARCHAR(20) NOT NULL,
    date DATE,
    timestamp VARCHAR(50),
    source VARCHAR(100),
    author_handle VARCHAR(100),
    bot_like INTEGER,
    engagement_clean REAL,
    text TEXT,
    total REAL,
    hits INTEGER,
    compound REAL,
    label VARCHAR(20),
    is_bot INTEGER,
    PRIMARY KEY (post_id, symbol),
    FOREIGN KEY (symbol) REFERENCES coins(symbol)
);
