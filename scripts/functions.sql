-- Функция для подсчета количества научных работ исследователя
CREATE OR REPLACE FUNCTION folk.count_researcher_works(researcher_id INT)
RETURNS INT AS $$
DECLARE
    work_count INT;
BEGIN
    SELECT COUNT(*) INTO work_count
    FROM folk.researchers_group
    WHERE researcher = researcher_id;
    
    RETURN work_count;
END;
$$ LANGUAGE plpgsql;

-- Процедура для обновления статуса научной работы (актуальна/неактуальна)
CREATE OR REPLACE PROCEDURE folk.update_work_status(
    work_id INT,
    new_status BOOLEAN,
    valid_from TIMESTAMP DEFAULT NULL,
    valid_to TIMESTAMP DEFAULT NULL
)
AS $$
BEGIN
    IF new_status = FALSE THEN
        UPDATE folk.scientific_work
        SET is_current = new_status,
            valid_to = COALESCE(valid_to, CURRENT_TIMESTAMP)
        WHERE work_id = work_id;
    ELSE
        UPDATE folk.scientific_work
        SET is_current = new_status,
            valid_from = COALESCE(valid_from, CURRENT_TIMESTAMP),
            valid_to = NULL
        WHERE work_id = work_id;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- Функция для поиска фольклорных текстов по жанру с пагинацией
CREATE OR REPLACE FUNCTION folk.get_texts_by_genre(
    genre_filter VARCHAR(50),
    page_number INT DEFAULT 1,
    page_size INT DEFAULT 10
)
RETURNS TABLE(
    text_id INT,
    title_of_text VARCHAR(200),
    genre VARCHAR(50),
    description VARCHAR(500)
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        ft.text_id,
        ft.title_of_text,
        t.genre,
        t.description
    FROM 
        folk.folklore_text ft
    JOIN 
        folk.topic t ON ft.topic = t.topic_id
    WHERE 
        t.genre = genre_filter
    ORDER BY 
        ft.title_of_text
    LIMIT 
        page_size
    OFFSET 
        (page_number - 1) * page_size;
END;
$$ LANGUAGE plpgsql;