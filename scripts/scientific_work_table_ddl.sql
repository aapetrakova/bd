CREATE TABLE folk.scientific_work (
    work_id SERIAL PRIMARY KEY,
    title VARCHAR(50) NOT NULL,
    year_of_pub INTEGER,
    publisher VARCHAR(50),
    is_current BOOLEAN NOT NULL DEFAULT TRUE,
    valid_from TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    valid_to TIMESTAMP,
    UNIQUE (title, year_of_pub, is_current)
);