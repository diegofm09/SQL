DESCRIBE student;

SELECT * FROM student;


CREATE TABLE student(
    student_id INT PRIMARY KEY AUTO_INCREMENT, 
    student_name VARCHAR(20) NOT NULL,
    major VARCHAR(20) UNIQUE
);

DROP TABLE student;



ALTER TABLE student ADD gpa DECIMAL(3, 2);

ALTER TABLE student DROP gpa;



INSERT INTO student(student_name, major) VALUES('Jack', 'Biology');

INSERT INTO student(student_name, major) VALUES('Kate', "Sociology");

INSERT INTO student VALUES(3, NULL, 'Chemistry');

INSERT INTO student VALUES(4, 'Jack', 'Biology');

INSERT INTO student VALUES(5, 'Mike', 'Computer Science');