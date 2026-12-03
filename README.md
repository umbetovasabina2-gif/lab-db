# Учебный центр

```mermaid
erDiagram
  TEACHERS ||--o{ COURSES : ведёт
  STUDENTS ||--o{ ENROLLMENTS : записан
  COURSES ||--o{ ENROLLMENTS : имеет
  TEACHERS {
    int id PK
    string full_name
    string email UK
  }
  STUDENTS {
    int id PK
    string full_name
    string email UK
    string group_name
  }
  COURSES {
    int id PK
    string title
    string description
    int hours
    int teacher_id FK
  }
  ENROLLMENTS {
    int student_id PK,FK
    int course_id PK,FK
    date enrolled_at
    int grade
  }
```


## Третья нормальная форма

Все значения в таблицах атомарные, повторяющихся групп нет (1НФ). В таблице записей оценка и дата зависят от пары студент и курс целиком (2НФ). Данные о преподавателях, студентах и курсах хранятся в отдельных таблицах и связаны ключами, поэтому нет зависимостей между неключевыми полями (3НФ).
