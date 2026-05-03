--Запрос, который выводит научные работы и национальности, которым они посвящены в порядке убывания количества текстов, связанных с ними, и само количество текстов
-- scientific_work_title | nation | text_count

SELECT sw.title AS scientific_work_title, r.nation, COUNT(ft.text_id) AS text_count
FROM folk.scientific_work AS sw
JOIN folk.folk_research AS fr ON sw.work_id = fr.scientific_work
JOIN folk.folklore_text AS ft ON fr.folk_text = ft.text_id
JOIN folk.folk_text_region AS ftr ON ft.text_id = ftr.folk_text
JOIN folk.region AS r ON ftr.region = r.region_id
GROUP BY sw.title, r.nation
ORDER BY text_count DESC;