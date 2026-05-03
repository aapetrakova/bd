import pytest
from collections import defaultdict
from conftest import load_sql_script

class TestScript2:
    """Тесты для script_2.sql - персонажи и их ранги в текстах"""
    
    @pytest.fixture
    def script(self):
        return load_sql_script('script_2')

    def test_result_structure(self, db_cursor, script):
        db_cursor.execute(script)
        assert [desc[0] for desc in db_cursor.description] == [
            'title_of_text', 'name_of_character', 'character_rank'
        ]

    def test_ranks_are_sequential(self, db_cursor, script):
        db_cursor.execute(script)
        results = db_cursor.fetchall()
        
        text_chars = defaultdict(list)
        for title, char, rank in results:
            text_chars[title].append(rank)
        
        for ranks in text_chars.values():
            assert ranks == sorted(ranks)
            assert all(i+1 == ranks[i] for i in range(len(ranks)))
