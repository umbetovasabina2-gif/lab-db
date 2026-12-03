-- 1. Курсы длительностью более 30 часов, по убыванию часов
SELECT * FROM courses WHERE hours > 30 ORDER BY hours DESC LIMIT 3;

-- 2. Курсы вместе с преподавателями (INNER JOIN)
SELECT c.title, t.full_name AS teacher
FROM courses c INNER JOIN teachers t ON t.id = c.teacher_id;

-- 3. Курсы, на которые никто не записан (LEFT JOIN)
SELECT c.title
FROM courses c LEFT JOIN enrollments e ON e.course_id = c.id
WHERE e.course_id IS NULL;

-- 4. Студент, курс, оценка (JOIN трёх таблиц)
SELECT s.full_name, c.title, e.grade
FROM enrollments e
JOIN students s ON s.id = e.student_id
JOIN courses c ON c.id = e.course_id;

-- 5. Средняя оценка по курсам, только выше 70
SELECT c.title, ROUND(AVG(e.grade), 2) AS avg_grade
FROM courses c JOIN enrollments e ON e.course_id = c.id
GROUP BY c.title
HAVING AVG(e.grade) > 70;

-- 6. Студенты с оценкой выше средней по всем записям
SELECT DISTINCT s.full_name
FROM students s JOIN enrollments e ON e.student_id = s.id
WHERE e.grade > (SELECT AVG(grade) FROM enrollments);

-- 7. Изменить оценку и удалить запись
UPDATE enrollments SET grade = 80 WHERE student_id = 3 AND course_id = 4;
DELETE FROM enrollments WHERE student_id = 4 AND course_id = 1;

-- 8. Транзакция: записать студента на курс и выставить оценку
BEGIN;
INSERT INTO enrollments (student_id, course_id) VALUES (1, 3);
UPDATE enrollments SET grade = 92 WHERE student_id = 1 AND course_id = 3;
COMMIT;
