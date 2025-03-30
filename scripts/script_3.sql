-- Запрос, подсчитывающий, сколько персонажей живет в том или ином регионе. Формат вывода:
-- name_of_region | character_count

SELECT r.name_of_region, COUNT(cr.folk_character) AS character_count
FROM folk.region AS r
LEFT JOIN folk.character_region AS cr ON r.region_id = cr.region
GROUP BY r.region_id
HAVING COUNT(cr.folk_character) > 0;