--Запрос, который выводит все научные работы, которые валидны на данный момент, а также научную группу, которая создала эту работу

SELECT sw.title, rg.name_of_group
FROM folk.scientific_work AS sw
JOIN folk.researchers_group AS rg ON sw.work_id = rg.scientific_work
WHERE sw.is_current = TRUE
  AND (sw.valid_from IS NULL OR sw.valid_from <= CURRENT_TIMESTAMP)
  AND (sw.valid_to IS NULL OR sw.valid_to >= CURRENT_TIMESTAMP);