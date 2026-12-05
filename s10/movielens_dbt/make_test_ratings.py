import csv
import random
from datetime import datetime, timedelta

random.seed(1)

def read_ids(path):
    with open(path, newline="", encoding="utf-8") as f:
        r = csv.reader(f)
        next(r)  # fejléc
        return [row[0] for row in r if row]

users = read_ids("ingestion/data/users.csv")
movies = read_ids("ingestion/data/movies.csv")

start = datetime(2000, 1, 1)
with open("ingestion/data/ratings.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["id", "user_id", "movie_id", "rating", "rated_at"])
    for i in range(1, 100001):
        t = start + timedelta(seconds=random.randint(0, 3 * 365 * 24 * 3600))
        w.writerow([i, random.choice(users), random.choice(movies),
                    random.randint(1, 5), t.strftime("%Y-%m-%d %H:%M:%S")])