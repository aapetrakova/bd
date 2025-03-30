--Запрос, который выводит работы, опубликованные после 1980 года, и их авторов в формате
-- title | first_name | last_name

SELECT sw.title, r.first_name, r.last_name
FROM folk.scientific_work AS sw
JOIN folk.researchers_group AS rg ON sw.work_id = rg.scientific_work
JOIN folk.researcher AS r ON rg.researcher = r.researcher_id
WHERE sw.year_of_pub > 1980
ORDER BY sw.year_of_pub DESC;