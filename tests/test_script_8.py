import pytest
from conftest import load_sql_script

class TestScript8:
    """Тесты для script_8.sql - работы после 1980 года"""
    
    @pytest.fixture
    def script(self):
        return load_sql_script('script_8')

    def test_all_works_after_1980(self, db_cursor, script):
        db_cursor.execute(script)
        results = db_cursor.fetchall()
        
        assert all(row[3] > 1980 for row in results)  # year_of_pub

    def test_authors_are_correct(self, db_cursor, script):
        db_cursor.execute(script)
        results = db_cursor.fetchall()
        
        for title, first_name, last_name in results:
            db_cursor.execute("""
                SELECT r.first_name, r.last_name
                FROM folk.researcher r
                JOIN folk.researchers_group rg ON r.researcher_id = rg.researcher
                JOIN folk.scientific_work sw ON rg.scientific_work = sw.work_id
                WHERE sw.title = %s AND sw.year_of_pub > 1980
            """, (title,))
            authors = db_cursor.fetchall()
            assert (first_name, last_name) in authors
