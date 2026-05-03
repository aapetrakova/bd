CREATE TABLE folk.folklore_text (
    text_id SERIAL PRIMARY KEY,
    title_of_text VARCHAR(200) NOT NULL,
    topic INTEGER REFERENCES folk.topic(topic_id),
    ref_to_text VARCHAR(200)
);