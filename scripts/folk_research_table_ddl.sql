CREATE TABLE folk.folk_research (
    scientific_work INTEGER REFERENCES folk.scientific_work(work_id),
    folk_text INTEGER REFERENCES folk.folklore_text(text_id),
    folk_character INTEGER REFERENCES folk.character(character_id)
);