--Запрос, который выводит, в каком жанре написано произведение

SELECT ft.title_of_text AS folklore_text_title, t.genre
FROM folk.folklore_text AS ft
JOIN folk.topic AS t ON ft.topic = t.topic_id;