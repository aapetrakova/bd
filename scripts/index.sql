-- Поиск научных работ по году публикации
CREATE INDEX idx_scientific_work_year
ON folk.scientific_work(year_of_pub);

-- Поиск фольклорных текстов по теме
CREATE INDEX idx_folklore_text_topic
ON folk.folklore_text(topic);

-- Поиск персонажей по описанию (для полнотекстового поиска)
CREATE INDEX idx_character_description
ON folk.character
USING gin(to_tsvector('russian', description));

-- Индекс для ускорения соединений в таблице folk_research
CREATE INDEX idx_folk_research_text_character
ON folk.folk_research(folk_text, folk_character);