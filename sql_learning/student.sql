DESCRIBE student;



SELECT * FROM student;

SELECT student_name, major FROM student WHERE student_name <> 'Mike' ORDER BY student_name DESC LIMIT 3;

SELECT * FROM student WHERE student_name IN ('Claire', 'Kate', 'Mike');



CREATE TABLE student(
    student_id INT PRIMARY KEY AUTO_INCREMENT, 
    student_name VARCHAR(20) NOT NULL,
    major VARCHAR(20)
);

DROP TABLE student;



ALTER TABLE student ADD gpa DECIMAL(3, 2);

ALTER TABLE student DROP gpa;



INSERT INTO student(student_name, major) VALUES('Jack', 'Biology');

INSERT INTO student(student_name, major) VALUES('Kate', "Sociology");

INSERT INTO student VALUES(3, "Diego", 'Chemistry');

INSERT INTO student VALUES(4, 'Jack', 'Aeronautics');

INSERT INTO student VALUES(5, 'Mike', 'Computer Science');




UPDATE student SET major = 'Bio' WHERE major = 'Biology';

UPDATE student SET major = 'Biochemistry' WHERE major = 'Biology' or major = 'Chemistry';

UPDATE student SET student_name = 'Tom', major = 'Undecided' WHERE student_id = 1;




DELETE FROM student WHERE student_id = 5;




