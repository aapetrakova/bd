-- Представление для отображения информации о фольклорных текстах с их темами и жанрами
CREATE OR REPLACE VIEW folk.folklore_texts_with_topics AS
SELECT 
    ft.text_id,
    ft.title_of_text,
    t.name_of_topic AS topic_name,
    t.genre,
    ft.ref_to_text
FROM 
    folk.folklore_text ft
JOIN 
    folk.topic t ON ft.topic = t.topic_id;

-- Представление для отображения исследователей и их научных работ
CREATE OR REPLACE VIEW folk.researchers_with_works AS
SELECT 
    r.researcher_id,
    r.first_name,
    r.last_name,
    r.patronymic,
    sw.work_id,
    sw.title AS work_title,
    sw.year_of_pub,
    rg.name_of_group AS research_group
FROM 
    folk.researcher r
JOIN 
    folk.researchers_group rg ON r.researcher_id = rg.researcher
JOIN 
    folk.scientific_work sw ON rg.scientific_work = sw.work_id
WHERE 
    sw.is_current = TRUE;