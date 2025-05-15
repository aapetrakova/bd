-- 1. Триггер для автоматического обновления valid_to при изменении is_current на FALSE
CREATE OR REPLACE TRIGGER trg_update_valid_to
BEFORE UPDATE OF is_current ON folk.scientific_work
FOR EACH ROW
WHEN (NEW.is_current = FALSE and
	OLD.is_current = TRUE)
EXECUTE FUNCTION folk.update_valid_to();

-- Функция для триггера
CREATE OR REPLACE FUNCTION folk.update_valid_to()
RETURNS TRIGGER AS $$
BEGIN
    NEW.valid_to = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 2. Триггер для проверки уникальности комбинации названия текста и темы
CREATE OR REPLACE TRIGGER trg_check_unique_text_topic
BEFORE INSERT OR UPDATE OF title_of_text, topic ON folk.folklore_text
FOR EACH ROW
EXECUTE FUNCTION folk.check_unique_text_topic();

-- Функция для триггера
CREATE OR REPLACE FUNCTION folk.check_unique_text_topic()
RETURNS TRIGGER AS $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM folk.folklore_text 
        WHERE title_of_text = NEW.title_of_text 
        AND topic = NEW.topic
        AND text_id != COALESCE(NEW.text_id, -1)
    ) THEN
        RAISE EXCEPTION 'Текст с таким названием уже существует для данной темы';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 3. Триггер для ведения журнала изменений в таблице character
CREATE OR REPLACE TRIGGER trg_log_character_changes
AFTER INSERT OR UPDATE OR DELETE ON folk.character
FOR EACH ROW
EXECUTE FUNCTION folk.log_character_changes();

-- Функция для триггера
CREATE OR REPLACE FUNCTION folk.log_character_changes()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'DELETE' THEN
        INSERT INTO folk.character_audit(
			character_id,
			name_of_character,
			operation_type)
        VALUES (
			OLD.character_id,
			OLD.name_of_character,
			'DELETE');
    ELSIF TG_OP = 'UPDATE' THEN
        INSERT INTO folk.character_audit(
			character_id,
			name_of_character,
			operation_type)
        VALUES (
			NEW.character_id,
			NEW.name_of_character,
			'UPDATE');
    ELSIF TG_OP = 'INSERT' THEN
        INSERT INTO folk.character_audit(
			character_id,
			name_of_character,
			operation_type)
        VALUES (
			NEW.character_id,
			NEW.name_of_character,
			'INSERT');
    END IF;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

-- Создаем таблицу для аудита, если она еще не существует
CREATE TABLE IF NOT EXISTS folk.character_audit (
    audit_id SERIAL PRIMARY KEY,
    character_id INT,
    name_of_character VARCHAR(50),
    operation_type VARCHAR(10),
    changed_by VARCHAR(50) DEFAULT current_user,
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);