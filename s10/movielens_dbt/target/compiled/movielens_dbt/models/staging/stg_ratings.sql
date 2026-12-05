SELECT
    TRIM(id)::INT AS rating_id,
    TRIM(user_id)::INT AS user_id,
    TRIM(movie_id)::INT AS movie_id,
    TRIM(rating)::INT AS rating,
    TRIM(rated_at)::TIMESTAMP AS rated_at
FROM "movielens_dbt"."bronze"."ratings"