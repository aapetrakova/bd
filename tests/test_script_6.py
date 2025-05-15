import pytest
from conftest import load_sql_script

class TestScript6:
    """Тесты для script_6.sql - актуальные научные работы"""
    
    @pytest.fixture
    def script(self):
        return load_sql_script('script_6')

    def test_returns_only_current_works(self, db_cursor, script):
        db_cursor.execute(script)
        results = db_cursor.fetchall()
        
        # Проверяем, что все работы актуальны
        db_cursor.execute("""
            SELECT work_id FROM folk.scientific_work 
            WHERE is_current = TRUE
            AND (valid_from IS NULL OR valid_from <= CURRENT_TIMESTAMP)
            AND (valid_to IS NULL OR valid_to >= CURRENT_TIMESTAMP)
        """)
        current_works = {row[0] for row in db_cursor.fetchall()}
        
        assert all(row[0] in current_works for row in results)
