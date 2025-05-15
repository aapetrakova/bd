CREATE TABLE folk.topic (
    topic_id SERIAL PRIMARY KEY,
    name_of_topic VARCHAR(50) NOT NULL,
    genre VARCHAR(50),
    description VARCHAR(500)
);