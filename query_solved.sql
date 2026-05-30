USE employee;

SELECT *
FROM employees;

SELECT *
FROM department;

SELECT *
FROM skill;

SELECT *
FROM map;

SELECT d_name AS "department", COUNT(*) AS "employees_count"
FROM department AS d
LEFT JOIN employees AS e
ON d.d_id = e.d_id
GROUP BY d.d_id;

SELECT d.d_name AS "department", e.e_first_name AS "employees"
FROM department AS d
LEFT JOIN employees AS e
ON d.d_id = e.d_id;

SELECT s_name AS "skills", COUNT(*) AS "employees_count"
FROM skill AS s
LEFT JOIN map AS m
ON m.s_id = s.s_id
LEFT JOIN employees AS e
ON e.e_id = m.e_id
GROUP BY s.s_id;

SELECT e.e_first_name AS "employees", s.s_name AS "skill"
FROM employees e
LEFT JOIN map m 
ON e.e_id = m.e_id
LEFT JOIN skill s 
ON m.s_id = s.s_id;

