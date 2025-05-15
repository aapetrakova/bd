import pytest
from conftest import load_sql_script

class TestScript1:
    """Тесты для script_1.sql - количество работ исследователей"""
    
    @pytest.fixture
    def script(self):
        return load_sql_script('script_1')

    def test_returns_correct_columns(self, db_cursor, script):
        db_cursor.execute(script)
        assert [desc[0] for desc in db_cursor.description] == [
            'first_name', 'last_name', 'work_count'
        ]

    def test_counts_are_accurate(self, db_cursor, script):
        # Проверяем точность подсчета работ
        db_cursor.execute("""
            SELECT r.researcher_id, COUNT(rg.scientific_work)
            FROM folk.researcher r
            LEFT JOIN folk.researchers_group rg ON r.researcher_id = rg.researcher
            GROUP BY r.researcher_id
            ORDER BY COUNT(rg.scientific_work) DESC
        """)
        expected_counts = {row[0]: row[1] for row in db_cursor.fetchall()}
        
        db_cursor.execute(script)
        for row in db_cursor.fetchall():
            # Для проверки точности нужно сопоставить с исходными данными
            db_cursor.execute(
                "SELECT researcher_id FROM folk.researcher WHERE first_name = %s AND last_name = %s",
                (row[0], row[1])
            )
            res_id = db_cursor.fetchone()[0]
            assert row[2] == expected_counts[res_id]
