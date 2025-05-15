import pytest
from conftest import load_sql_script

class TestScript10:
    """Тесты для script_10.sql - жанры текстов"""
    
    @pytest.fixture
    def script(self):
        return load_sql_script('script_10')

    def test_genres_match_source(self, db_cursor, script):
        db_cursor.execute(script)
        results = db_cursor.fetchall()
        
        # Проверяем соответствие с исходными данными
        db_cursor.execute("""
            SELECT ft.title_of_text, t.genre
            FROM folk.folklore_text ft
            JOIN folk.topic t ON ft.topic = t.topic_id
        """)
        expected = {row[0]: row[1] for row in db_cursor.fetchall()}
        
        for row in results:
            assert row[1] == expected[row[0]]
