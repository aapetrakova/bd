CREATE TABLE folk.character_region (
    folk_character INTEGER REFERENCES folk.character(character_id),
    region INTEGER REFERENCES folk.region(region_id)
);