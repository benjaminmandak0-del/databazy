CREATE SCHEMA IF NOT EXISTS gold;

DROP TABLE IF EXISTS gold.fact_rating;
DROP TABLE IF EXISTS gold.dim_user;
DROP TABLE IF EXISTS gold.dim_movies;
DROP TABLE IF EXISTS gold.dim_date;
DROP TABLE IF EXISTS gold.dim_time;

CREATE TABLE gold.dim_time (
    time_id     INT PRIMARY KEY,      
    rated_time  TIME NOT NULL,
    hour        INT  NOT NULL,
    minute      INT  NOT NULL,
    second      INT  NOT NULL,
    time_of_day VARCHAR(20) NOT NULL
);

CREATE TABLE gold.dim_date (
    date_id     INT PRIMARY KEY,      
    rated_at    DATE NOT NULL,
    day         INT  NOT NULL,
    month       INT  NOT NULL,
    year        INT  NOT NULL,
    day_of_week INT  NOT NULL,
    day_name    VARCHAR(20) NOT NULL,
    week        INT  NOT NULL,
    month_name  VARCHAR(20) NOT NULL,
    quarter     INT  NOT NULL
);

CREATE TABLE gold.dim_user (
    user_id    INT PRIMARY KEY,
    age        INT,
    gender     VARCHAR(10),
    occupation VARCHAR(100),
    zip_code   VARCHAR(20)
);

CREATE TABLE gold.dim_movies (
    movie_id     INT PRIMARY KEY,
    title        VARCHAR(500),
    release_year INT,
    genres       TEXT
);

CREATE TABLE gold.fact_rating (
    rating_id BIGSERIAL PRIMARY KEY,
    user_id   INT NOT NULL REFERENCES gold.dim_user(user_id),
    movie_id  INT NOT NULL REFERENCES gold.dim_movies(movie_id),
    date_id   INT NOT NULL REFERENCES gold.dim_date(date_id),
    time_id   INT NOT NULL REFERENCES gold.dim_time(time_id),
    rating    NUMERIC(2,1) NOT NULL
);

CREATE INDEX ON gold.fact_rating(user_id);
CREATE INDEX ON gold.fact_rating(movie_id);
CREATE INDEX ON gold.fact_rating(date_id);
CREATE INDEX ON gold.fact_rating(time_id);

INSERT INTO gold.dim_date
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT        AS date_id,
    d                                  AS rated_at,
    EXTRACT(day FROM d)::INT           AS day,
    EXTRACT(month FROM d)::INT         AS month,
    EXTRACT(year FROM d)::INT          AS year,
    EXTRACT(isodow FROM d)::INT        AS day_of_week,
    TRIM(TO_CHAR(d, 'Day'))            AS day_name,
    EXTRACT(week FROM d)::INT          AS week,
    TRIM(TO_CHAR(d, 'Month'))          AS month_name,
    EXTRACT(quarter FROM d)::INT       AS quarter
FROM GENERATE_SERIES(
        (SELECT MIN(rated_at)::DATE FROM silver.stg_ratings),
        (SELECT MAX(rated_at)::DATE FROM silver.stg_ratings),
        INTERVAL '1 day'
     ) AS gs(d);

INSERT INTO gold.dim_time
SELECT
    TO_CHAR(MAKE_INTERVAL(secs => sec), 'HH24MISS')::INT AS time_id,
    MAKE_TIME(sec / 3600, (sec / 60) % 60, sec % 60)     AS rated_time,
    sec / 3600                                           AS hour,
    (sec / 60) % 60                                      AS minute,
    sec % 60                                             AS second,
    CASE
        WHEN sec / 3600 BETWEEN 5  AND 11 THEN 'morning'
        WHEN sec / 3600 BETWEEN 12 AND 17 THEN 'afternoon'
        WHEN sec / 3600 BETWEEN 18 AND 21 THEN 'evening'
        ELSE 'night'
    END AS time_of_day
FROM GENERATE_SERIES(0, 86399) AS gs(sec);

INSERT INTO gold.dim_user (user_id, age, gender, occupation, zip_code)
SELECT user_id, age, gender, occupation, zip_code
FROM silver.stg_users;

INSERT INTO gold.dim_movies (movie_id, title, release_year, genres)
SELECT movie_id, title, release_year, genres
FROM silver.stg_movies;

INSERT INTO gold.fact_rating (user_id, movie_id, date_id, time_id, rating)
SELECT
    r.user_id,
    r.movie_id,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INT,
    TO_CHAR(r.rated_at, 'HH24MISS')::INT,
    r.rating
FROM silver.stg_ratings r;

SELECT 'dim_date'    AS tbl, COUNT(*) FROM gold.dim_date
UNION ALL SELECT 'dim_time',    COUNT(*) FROM gold.dim_time
UNION ALL SELECT 'dim_user',    COUNT(*) FROM gold.dim_user
UNION ALL SELECT 'dim_movies',  COUNT(*) FROM gold.dim_movies
UNION ALL SELECT 'fact_rating', COUNT(*) FROM gold.fact_rating;