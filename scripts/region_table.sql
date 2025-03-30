CREATE TABLE folk.region (
    region_id SERIAL PRIMARY KEY,
    name_of_region VARCHAR(50) NOT NULL,
    coords VARCHAR(200) NOT NULL,
    nation VARCHAR(50)
);