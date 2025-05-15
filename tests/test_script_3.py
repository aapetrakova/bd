import pytest
from conftest import load_sql_script

class TestScript3:
    """Тесты для script_3.sql - персонажи по регионам"""
    
    @pytest.fixture
    def script(self):
        return load_sql_script('script_3')

    def test_non_empty_results(self, db_cursor, script):
        db_cursor.execute(script)
        results = db_cursor.fetchall()
        assert len(results) > 0
        assert all(row[1] > 0 for row in results)

    def test_counts_match_source(self, db_cursor, script):
        # Проверяем соответствие с исходными данными
        db_cursor.execute("""
            SELECT r.region_id, COUNT(cr.folk_character)
            FROM folk.region r
            LEFT JOIN folk.character_region cr ON r.region_id = cr.region
            GROUP BY r.region_id
            HAVING COUNT(cr.folk_character) > 0
        """)
        expected = {row[0]: row[1] for row in db_cursor.fetchall()}
        
        db_cursor.execute(script)
        for row in db_cursor.fetchall():
            db_cursor.execute(
                "SELECT region_id FROM folk.region WHERE name_of_region = %s",
                (row[0],)
            )
            region_id = db_cursor.fetchone()[0]
            assert row[1] == expected[region_id]
