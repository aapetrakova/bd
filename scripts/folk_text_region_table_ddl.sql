CREATE TABLE folk.folk_text_region (
    folk_text INTEGER REFERENCES folk.folklore_text(text_id),
    region INTEGER REFERENCES folk.region(region_id)
);
