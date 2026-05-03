import pytest
from conftest import load_sql_script

class TestScript7:
    """Тесты для script_7.sql - персонажи в нескольких текстах"""
    
    @pytest.fixture
    def script(self):
        return load_sql_script('script_7')

    def test_counts_are_correct(self, db_cursor, script):
        db_cursor.execute(script)
        results = db_cursor.fetchall()
        
        # Проверяем точность подсчета
        db_cursor.execute("""
            SELECT c.character_id, COUNT(fr.folk_text)
            FROM folk.character c
            JOIN folk.folk_research fr ON c.character_id = fr.folk_character
            GROUP BY c.character_id
            HAVING COUNT(fr.folk_text) > 1
        """)
        expected_counts = {row[0]: row[1] for row in db_cursor.fetchall()}
        
        for char_name, count in results:
            db_cursor.execute(
                "SELECT character_id FROM folk.character WHERE name_of_character = %s",
                (char_name,)
            )
            char_id = db_cursor.fetchone()[0]
            assert count == expected_counts[char_id]
