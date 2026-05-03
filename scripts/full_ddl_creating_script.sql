CREATE SCHEMA folk;

CREATE TABLE folk.topic (
    topic_id SERIAL PRIMARY KEY,
    name_of_topic VARCHAR(50) NOT NULL,
    genre VARCHAR(50),
    description VARCHAR(500)
);

CREATE TABLE folk.folklore_text (
    text_id SERIAL PRIMARY KEY,
    title_of_text VARCHAR(200) NOT NULL,
    topic INTEGER REFERENCES folk.topic(topic_id),
    ref_to_text VARCHAR(200)
);

CREATE TABLE folk.character (
    character_id SERIAL PRIMARY KEY,
    name_of_character VARCHAR(50) NOT NULL,
    description VARCHAR(500)
);

CREATE TABLE folk.region (
    region_id SERIAL PRIMARY KEY,
    name_of_region VARCHAR(50) NOT NULL,
    coords VARCHAR(200) NOT NULL,
    nation VARCHAR(50)
);

CREATE TABLE folk.researcher (
    researcher_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    patronymic VARCHAR(50)
);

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

CREATE TABLE folk.folk_research (
    scientific_work INTEGER REFERENCES folk.scientific_work(work_id),
    folk_text INTEGER REFERENCES folk.folklore_text(text_id),
    folk_character INTEGER REFERENCES folk.character(character_id)
);


CREATE TABLE folk.folk_text_region (
    folk_text INTEGER REFERENCES folk.folklore_text(text_id),
    region INTEGER REFERENCES folk.region(region_id)
);

CREATE TABLE folk.researchers_group (
    name_of_group VARCHAR(50),
    researcher INTEGER REFERENCES folk.researcher(researcher_id),
    scientific_work INTEGER REFERENCES folk.scientific_work(work_id)
);

CREATE TABLE folk.character_region (
    folk_character INTEGER REFERENCES folk.character(character_id),
    region INTEGER REFERENCES folk.region(region_id)
);
