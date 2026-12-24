-- ============================================================
-- Сущность: grades (Оценки)
-- Автор: Кравец Никита (@nikitakravets8-hub)
-- Описание: таблица хранит оценки студентов за занятия.
-- ВАЖНО: колонки student_id и lesson_id объявлены как знаковый INT,
-- без UNSIGNED -- иначе FK не создастся (Error 3780: incompatible types).
-- ============================================================

USE Academy;

DROP TABLE IF EXISTS grades;

CREATE TABLE IF NOT EXISTS grades (
    id          INT NOT NULL AUTO_INCREMENT COMMENT 'Уникальный идентификатор оценки',
    student_id  INT NOT NULL COMMENT 'Студент, которому поставлена оценка (FK -> students.student_id)',
    lesson_id   INT NOT NULL COMMENT 'Занятие, за которое поставлена оценка (FK -> lessons.lesson_id)',
    grade       TINYINT NOT NULL COMMENT 'Оценка по пятибалльной шкале (1-5)',
    graded_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Дата и время выставления оценки',
    comment     VARCHAR(255) NULL COMMENT 'Комментарий преподавателя к оценке',

    PRIMARY KEY (id),

    CONSTRAINT chk_grades_grade
        CHECK (grade BETWEEN 1 AND 5),

    CONSTRAINT fk_grades_student
        FOREIGN KEY (student_id)
        REFERENCES students (student_id)
        ON UPDATE CASCADE,

    CONSTRAINT fk_grades_lesson
        FOREIGN KEY (lesson_id)
        REFERENCES lessons (lesson_id)
        ON UPDATE CASCADE
)
ENGINE = InnoDB
DEFAULT CHARSET = utf8mb4
COLLATE = utf8mb4_general_ci;

-- Проверка: таблица создалась и смотрим её структуру
SHOW CREATE TABLE Academy.grades;
