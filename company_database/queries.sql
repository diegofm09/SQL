SELECT * FROM employee;


SELECT * FROM client;


SELECT * FROM employee ORDER BY salary DESC;


SELECT * FROM employee ORDER BY sex, first_name, last_name;


SELECT * FROM employee LIMIT 5;


SELECT first_name AS forename, last_name AS surname FROM employee;


SELECT DISTINCT sex FROM employee;




SELECT COUNT(emp_id) FROM employee WHERE sex = 'F' and birth_date > '1970-01-01';


SELECT AVG(salary) FROM employee WHERE sex = 'M';


SELECT SUM(salary) FROM employee;


SELECT COUNT(sex), sex FROM employee GROUP BY sex;


SELECT SUM(total_sales), emp_id FROM works_with GROUP BY emp_id;


SELECT SUM(total_sales) AS money_spent, client_id FROM works_with GROUP BY client_id;



SELECT * FROM client WHERE client_name LIKE 'LLC%';


SELECT * FROM branch_supplier WHERE supplier_name LIKE '%Label%';


SELECT * FROM employee WHERE birth_date LIKE '____-10-__';


SELECT * FROM client WHERE client_name LIKE '%school%';



SELECT first_name AS NAMES FROM employee
UNION
SELECT branch_name FROM branch
UNION 
SELECT client_name FROM client;


SELECT client_name, branch_id FROM client
UNION
SELECT supplier_name, branch_id FROM branch_supplier;


SELECT total_sales FROM works_with
UNION
SELECT salary FROM employee;




SELECT employee.emp_id, employee.first_name, branch.branch_name
FROM employee
JOIN branch
ON employee.emp_id = branch.mgr_id;


SELECT employee.emp_id, employee.first_name, branch.branch_name
FROM employee
RIGHT JOIN branch
ON employee.emp_id = branch.mgr_id;


SELECT employee.emp_id, employee.first_name, branch.branch_name
FROM employee
LEFT JOIN branch
ON employee.emp_id = branch.mgr_id;



SELECT employee.first_name, employee.last_name
FROM employee
WHERE employee.emp_id IN (
    SELECT works_with.emp_id 
    FROM works_with 
    WHERE works_with.total_sales > 30000
);


SELECT * FROM client 
WHERE client.branch_id IN (
    SELECT branch.branch_id 
    FROM branch 
    WHERE branch.mgr_id = 102
    LIMIT 1
);

