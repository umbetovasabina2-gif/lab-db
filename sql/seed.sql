INSERT INTO teachers (full_name, email) VALUES
('Иванов Иван Иванович', 'ivanov@center.kz'),
('Петрова Анна Сергеевна', 'petrova@center.kz'),
('Сидоров Олег Николаевич', 'sidorov@center.kz'),
('Ким Мария Викторовна', 'kim@center.kz');

INSERT INTO students (full_name, email, group_name) VALUES
('Ахметова Айгерим', 'aigerim@mail.kz', 'ИС-21'),
('Бекова Динара', 'dinara@mail.kz', 'ИС-21'),
('Касымов Арман', 'arman@mail.kz', 'ИС-22'),
('Нурланов Тимур', 'timur@mail.kz', 'ИС-22'),
('Омарова Сабина', 'sabina@mail.kz', 'ИС-23');

INSERT INTO courses (title, description, hours, teacher_id) VALUES
('SQL и базы данных', 'Основы SQL и проектирование БД', 40, 1),
('Веб-разработка', 'HTML, CSS и JavaScript', 60, 2),
('Python для начинающих', 'Основы программирования', 30, 3),
('Тестирование ПО', 'Unit- и API-тесты', 24, 4),
('Алгоритмы', 'Структуры данных и алгоритмы', 50, 1);

INSERT INTO enrollments (student_id, course_id, enrolled_at, grade) VALUES
(1, 1, '2026-09-01', 85),
(1, 2, '2026-09-02', 90),
(2, 1, '2026-09-01', 72),
(2, 3, '2026-09-03', 65),
(3, 2, '2026-09-02', 78),
(3, 4, '2026-09-05', NULL),
(4, 1, '2026-09-04', 55),
(4, 3, '2026-09-04', 88),
(5, 2, '2026-09-06', 95),
(5, 4, '2026-09-06', NULL);
