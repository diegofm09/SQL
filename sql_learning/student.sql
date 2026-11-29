DESCRIBE student;

SELECT * FROM student;


CREATE TABLE student(
    student_id INT PRIMARY KEY,
    student_name VARCHAR(20),
    major VARCHAR(20)
);

DROP TABLE student;



ALTER TABLE student ADD gpa DECIMAL(3, 2);

ALTER TABLE student DROP gpa;



INSERT INTO student VALUES(1, 'Jack', 'Biology');

INSERT INTO student(student_id, student_name) VALUES(3, 'Diego');