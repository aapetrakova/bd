--Запрос, который выводит имена всех персонажей, в описании которых встречается слово "богатырь", а также произведения, в которых эти персонажи встречаются в формате
-- name_of_character | title_of_text

SELECT DISTINCT c.name_of_character, ft.title_of_text
FROM folk.character AS c
JOIN folk.folk_research AS fr ON c.character_id = fr.folk_character
JOIN folk.folklore_text AS ft ON fr.folk_text = ft.text_id
WHERE LOWER(c.description) LIKE '%богатырь%';