import pytest
from conftest import load_sql_script

class TestScript4:
    """Тесты для script_4.sql - персонажи эвенкийской мифологии"""
    
    @pytest.fixture
    def script(self):
        return load_sql_script('script_4')

    def test_returns_only_evenki_chars(self, db_cursor, script):
        db_cursor.execute(script)
        results = db_cursor.fetchall()
        
        # Получаем всех персонажей эвенков из БД
        db_cursor.execute("""
            SELECT DISTINCT c.name_of_character
            FROM folk.character c
            JOIN folk.character_region cr ON c.character_id = cr.folk_character
            JOIN folk.region r ON cr.region = r.region_id
            WHERE r.nation = 'эвенки'
        """)
        evenki_chars = {row[0] for row in db_cursor.fetchall()}
        
        assert all(row[0] in evenki_chars for row in results)
