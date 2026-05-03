--  Запрос, который выводит имена исследователей и количество их научных работ, отсортированных по убыванию количества работ, в формате
-- first_name | last_name | work_count

SELECT r.first_name, r.last_name, COUNT(sw.work_id) AS work_count
FROM folk.researcher as r
LEFT JOIN folk.researchers_group as rg ON r.researcher_id = rg.researcher
LEFT JOIN folk.scientific_work AS sw ON rg.scientific_work = sw.work_id
GROUP BY r.researcher_id
ORDER BY work_count DESC;