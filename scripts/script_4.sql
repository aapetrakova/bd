-- Запрос, который выводит имена всех мифических существ, которые встречаются в мифологии эвенков

SELECT DISTINCT c.name_of_character
FROM folk.character AS c
JOIN folk.character_region AS cr ON c.character_id = cr.folk_character
JOIN folk.region AS r ON cr.region = r.region_id
WHERE r.nation = 'эвенки';