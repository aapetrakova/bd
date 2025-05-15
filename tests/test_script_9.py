import pytest
from conftest import load_sql_script

class TestScript9:
    """Тесты для script_9.sql - работы по национальностям"""
    
    @pytest.fixture
    def script(self):
        return load_sql_script('script_9')

    def test_counts_match_source(self, db_cursor, script):
        db_cursor.execute(script)
        results = db_cursor.fetchall()
        
        # Проверяем точность подсчета
        db_cursor.execute("""
            SELECT sw.title, r.nation, COUNT(ft.text_id)
            FROM folk.scientific_work sw
            JOIN folk.folk_research fr ON sw.work_id = fr.scientific_work
            JOIN folk.folklore_text ft ON fr.folk_text = ft.text_id
            JOIN folk.folk_text_region ftr ON ft.text_id = ftr.folk_text
            JOIN folk.region r ON ftr.region = r.region_id
            GROUP BY sw.title, r.nation
        """)
        expected = {(row[0], row[1]): row[2] for row in db_cursor.fetchall()}
        
        for row in results:
            assert (row[0], row[1]) in expected
            assert row[2] == expected[(row[0], row[1])]
