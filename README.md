# Course_project_Databases_2025

##О проекте

 В ходе проекта разрабатывается база данных для хранения и использования материалов, посвященных фольклористике и мифологии народов России.

##Концептуальная модель

-[][](https://gitlab.atp-fivt.org/petrakovaan/course_project_databases_2025/-/blob/dev/docs/%D0%9A%D0%BE%D0%BD%D1%86%D0%B5%D0%BF%D1%82%D1%83%D0%B0%D0%BB%D1%8C%D0%BD%D0%B0%D1%8F_%D0%BC%D0%BE%D0%B4%D0%B5%D0%BB%D1%8C.drawio.png?ref_type=heads)

##Логическая модель

-[][](https://gitlab.atp-fivt.org/petrakovaan/course_project_databases_2025/-/blob/dev/docs/%D0%9B%D0%BE%D0%B3%D0%B8%D1%87%D0%B5%D1%81%D0%BA%D0%B0%D1%8F_%D0%BC%D0%BE%D0%B4%D0%B5%D0%BB%D1%8C.drawio_1_.png?ref_type=heads)

##Физическая модель

-[][][(https://gitlab.atp-fivt.org/petrakovaan/course_project_databases_2025/-/blob/dev/docs/%D0%A4%D0%B8%D0%B7%D0%B8%D1%87%D0%B5%D1%81%D0%BA%D0%B0%D1%8F_%D0%BC%D0%BE%D0%B4%D0%B5%D0%BB%D1%8C.png?ref_type=heads)

##Сценарии использования

 Скрипты запускаются в следующем порядке:
 1. 'ddl_schema.sql' --- создание схемы
 2. 'topic_table_ddl.sql' --- создание таблицы TOPIC
 3. 'folklore_text_table_ddl.sql' --- создание таблицы FOLKLORE_TEXT
 4. 'region_table_ddl.sql' --- создание таблицы REGION
 5. 'character_table_ddl.sql' --- создание таблицы CHARACTER
 6. 'scientific_work_table_ddl.sql' --- создание таблицы SCIENTIFIC_WORK
 7. 'researcher_table_ddl.sql' --- создание таблицы RESEARCHER
 8. 'folk_research_table_ddl.sql' --- создание таблицы FOLK_RESEARCH
 9. 'folk_text_region_table_ddl.sql' --- создание таблицы FOLK_TEXT_REGION
 10. 'character_region_table_ddl.sql' --- создание таблицы CHARACTER_REGION
 11. 'researchers_group_table_ddl.sql' --- создание таблицы RESEARCHERS_GROUP
 12. 'insert_1.sql' ... 'insert_10.sql' --- вставка значений в таблицу
 13. 'script_1.sql' ... 'script_10.sql' --- запросы
 14. 'remove_schema.sql' --- удалить схему
