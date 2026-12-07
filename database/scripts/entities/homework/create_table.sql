CREATE TABLE homework (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY COMMENT 'Идентификатор домашнего задания',
    lesson_id INT UNSIGNED NOT NULL COMMENT 'Занятие, к которому относится задание',
    title VARCHAR(255) NOT NULL COMMENT 'Название задания',
    description TEXT COMMENT 'Условие задания',
    due_date DATE NOT NULL COMMENT 'Дата сдачи',
    CONSTRAINT fk_homework_lesson
        FOREIGN KEY (lesson_id) REFERENCES lessons (id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Домашние задания';
