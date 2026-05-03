CREATE TABLE folk.researchers_group (
    name_of_group VARCHAR(50),
    researcher INTEGER REFERENCES folk.researcher(researcher_id),
    scientific_work INTEGER REFERENCES folk.scientific_work(work_id)
);