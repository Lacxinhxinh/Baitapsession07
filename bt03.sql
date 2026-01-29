CREATE TABLE post (
    post_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    tags TEXT[],
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE
);

CREATE TABLE post_like (
    user_id INT NOT NULL,
    post_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, post_id)
);
--1
SELECT *
FROM post
WHERE content ILIKE '%sql%';

CREATE INDEX idx_post_content_lower
ON post (LOWER(content));
SELECT *
FROM post
WHERE LOWER(content) LIKE '%sql%';


CREATE EXTENSION IF NOT EXISTS pg_trgm;

CREATE INDEX idx_post_content_trgm
ON post
USING GIN (content gin_trgm_ops);

SELECT *
FROM post
WHERE content ILIKE '%sql%';

--2
SELECT *
FROM post
WHERE tags @> ARRAY['travel'];

