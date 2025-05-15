--Запрос, который выводит персонажей, которые встречаются более, чем в одном произведении, в формате
-- name_of_character | text_count

SELECT c.name_of_character, COUNT(fr.folk_text) AS text_count
FROM folk.character AS c
JOIN folk.folk_research AS fr ON c.character_id = fr.folk_character
GROUP BY c.character_id
HAVING COUNT(fr.folk_text) > 1;