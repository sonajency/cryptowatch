import re
import math
from datetime import datetime, timedelta
from collections import Counter

def parse_timestamp(t):
    t = t.strip()
    if not t:
        return None
    for fmt in ["%Y-%m-%d %H:%M:%S", "%Y-%m-%dT%H:%M:%SZ"]:
        try:
            return datetime.strptime(t, fmt)
        except ValueError:
            continue
    return None


def parse_engagement(e):
    e = e.strip().lower()

    if not e:
        return None

    try:
        if e.endswith("k"):
            return int(round(float(e[:-1]) * 1000))
        return int(e)
    except ValueError:
        return None


def clean_mentions(text):
    text = text.strip().upper()
    text = text.replace("$", "")
    symbols = re.split(r"[,;|\s]+", text)
    return sorted(set(
        s for s in symbols if s in valid_coins
    ))


def tokenize(text):
    return re.findall(
        r"\b\w+\b|[🚀🔥💎🌕💀😭😂😱📈📉]",
        text.lower()
    )


def score_text(text, lexicon, modifiers):
    tokens = tokenize(text)
    total = 0
    hits = 0

    for i, word in enumerate(tokens):
        if word not in lexicon:
            continue

        score = lexicon[word]
        hits += 1

        if i > 0:
            prev = tokens[i-1]
            if prev in modifiers:
                kind, factor = modifiers[prev]
                if kind != "negator":
                    score *= factor

        for prev in tokens[max(0, i-2):i]:
            if prev in modifiers:
                if modifiers[prev][0] == "negator":
                    score *= -1
                    break

        total += score

    return total, hits


def label_from_total(total):
    if total >= 1:
        return "positive"
    elif total <= -1:
        return "negative"
    else:
        return "neutral"


def compound_score(total):
    return total / (abs(total) + 3)



valid_coins = {"BTC","ETH","SOL","BNB","XRP","ADA","DOGE","LINK"}
new_words = {
    "moon": 2,
    "100x": 2,
    "🚀": 3,
    "ath": 2,
    "hodling": 1,
    "lfg": 2,
    "mooning": 3,
    "wagmi": 2,
    "pumping": 2,
    "ngmi": -2,
    "dumping": -2,
    "rugged": -3,
    "fud": -2,
    "rekt": -3,
    "liquidated": -3,
    "capitulation": -3,
    "bagholder": -2
}

