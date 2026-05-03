import pytest
import psycopg2
import os
from pathlib import Path
from dotenv import load_dotenv

load_dotenv()

def execute_sql_file(conn, file_path):
    """Выполняет SQL-скрипт из файла"""
    with open(file_path, 'r', encoding='utf-8') as f:
        sql = f.read()
    with conn.cursor() as cur:
        cur.execute(sql)
    conn.commit()

def setup_database(conn):
    """Создает схему и таблицы если они не существуют"""
    with conn.cursor() as cur:
        # Создаем схему, если не существует
        cur.execute("CREATE SCHEMA IF NOT EXISTS folk;")
        
        # Создаем все таблицы (IF NOT EXISTS для идемпотентности)
        cur.execute("""
        CREATE TABLE IF NOT EXISTS folk.topic (
            topic_id SERIAL PRIMARY KEY,
            name_of_topic VARCHAR(50) NOT NULL,
            genre VARCHAR(50),
            description VARCHAR(500)
        );
        
        CREATE TABLE IF NOT EXISTS folk.folklore_text (
            text_id SERIAL PRIMARY KEY,
            title_of_text VARCHAR(200) NOT NULL,
            topic INTEGER REFERENCES folk.topic(topic_id),
            ref_to_text VARCHAR(200)
        );
        
        CREATE TABLE IF NOT EXISTS folk.character (
            character_id SERIAL PRIMARY KEY,
            name_of_character VARCHAR(50) NOT NULL,
            description VARCHAR(500)
        );
        
        CREATE TABLE IF NOT EXISTS folk.region (
            region_id SERIAL PRIMARY KEY,
            name_of_region VARCHAR(50) NOT NULL,
            coords VARCHAR(200) NOT NULL,
            nation VARCHAR(50)
        );
        
        CREATE TABLE IF NOT EXISTS folk.researcher (
            researcher_id SERIAL PRIMARY KEY,
            first_name VARCHAR(50) NOT NULL,
            last_name VARCHAR(50) NOT NULL,
            patronymic VARCHAR(50)
        );
        
        CREATE TABLE IF NOT EXISTS folk.scientific_work (
            work_id SERIAL PRIMARY KEY,
            title VARCHAR(50) NOT NULL,
            year_of_pub INTEGER,
            publisher VARCHAR(50),
            is_current BOOLEAN NOT NULL DEFAULT TRUE,
            valid_from TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
            valid_to TIMESTAMP,
            UNIQUE (title, year_of_pub, is_current)
        );
        
        CREATE TABLE IF NOT EXISTS folk.folk_research (
            scientific_work INTEGER REFERENCES folk.scientific_work(work_id),
            folk_text INTEGER REFERENCES folk.folklore_text(text_id),
            folk_character INTEGER REFERENCES folk.character(character_id)
        );
        
        CREATE TABLE IF NOT EXISTS folk.folk_text_region (
            folk_text INTEGER REFERENCES folk.folklore_text(text_id),
            region INTEGER REFERENCES folk.region(region_id)
        );
        
        CREATE TABLE IF NOT EXISTS folk.researchers_group (
            name_of_group VARCHAR(50),
            researcher INTEGER REFERENCES folk.researcher(researcher_id),
            scientific_work INTEGER REFERENCES folk.scientific_work(work_id)
        );
        
        CREATE TABLE IF NOT EXISTS folk.character_region (
            folk_character INTEGER REFERENCES folk.character(character_id),
            region INTEGER REFERENCES folk.region(region_id)
        );
        
        CREATE TABLE IF NOT EXISTS folk.character_audit (
            audit_id SERIAL PRIMARY KEY,
            character_id INT,
            name_of_character VARCHAR(50),
            operation_type VARCHAR(10),
            changed_by VARCHAR(50) DEFAULT current_user,
            change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
        """)
        
        # Заполняем тестовыми данными, если таблицы пустые
        for table in ['topic', 'folklore_text', 'character', 'region', 'researcher', 'scientific_work']:
            cur.execute(f"SELECT COUNT(*) FROM folk.{table}")
            if cur.fetchone()[0] == 0:
                data_path = Path(__file__).parent.parent / 'scripts' / 'full_insert_script.sql'
                execute_sql_file(conn, data_path)
                break  #  заполняет все таблицы

@pytest.fixture(scope='session')
def db_connection():
    """Фикстура подключения к тестовой БД с автоматическим созданием таблиц"""
    conn = psycopg2.connect(
        dbname=os.getenv('DB_NAME', 'postgres'),
        user=os.getenv('DB_USER', 'postgres'),
        password=os.getenv('DB_PASSWORD', 'postgres'),
        host=os.getenv('DB_HOST', 'localhost')
    )
    conn.autocommit = False
    
    # Убедимся, что база данных инициализирована
    setup_database(conn)
    
    yield conn
    conn.close()

@pytest.fixture(scope='function')
def db_cursor(db_connection):
    """Фикстура курсора с автоматическим откатом изменений"""
    with db_connection.cursor() as cur:
        yield cur
        db_connection.rollback()

def load_sql_script(script_name):
    """Загрузка SQL-скрипта из папки scripts"""
    script_path = Path(__file__).parent.parent / 'scripts' / f'{script_name}.sql'
    with open(script_path, 'r', encoding='utf-8') as f:
        return f.read()
