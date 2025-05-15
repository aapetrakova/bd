CREATE TABLE folk.character (
    character_id SERIAL PRIMARY KEY,
    name_of_character VARCHAR(50) NOT NULL,
    description VARCHAR(500)
);