-- Запрос выводит названия фольклорных произведений и их персонажей, присваивая персонажам ранг внутри произведения. Формат вывода:
-- title_of_text | name_of_character | character_rank

SELECT ft.title_of_text, c.name_of_character,
       ROW_NUMBER() OVER (PARTITION BY ft.text_id ORDER BY c.name_of_character) AS character_rank
FROM folk.folklore_text AS ft
JOIN folk.folk_research AS fr ON ft.text_id = fr.folk_text
JOIN folk.character AS c ON fr.folk_character = c.character_id;
