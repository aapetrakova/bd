import pytest
from conftest import load_sql_script

class TestScript5:
    """Тесты для script_5.sql - персонажи с описанием 'богатырь'"""
    
    @pytest.fixture
    def script(self):
        return load_sql_script('script_5')

    def test_all_results_contain_hero(self, db_cursor, script):
        db_cursor.execute(script)
        results = db_cursor.fetchall()
        
        # Проверяем, что в описании действительно есть "богатырь"
        for char_name, _ in results:
            db_cursor.execute(
                "SELECT description FROM folk.character WHERE name_of_character = %s",
                (char_name,)
            )
            desc = db_cursor.fetchone()[0]
            assert 'богатырь' in desc.lower()
