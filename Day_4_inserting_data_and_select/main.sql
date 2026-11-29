USE sql_practice;

DESCRIBE student;

ALTER TABLE student DROP gpa;

INSERT INTO student VALUES(1, 'Jack', 'Biology');

SELECT * FROM student;

INSERT INTO student(student_id, student_name) VALUES(3, 'Diego');
