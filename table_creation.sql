CREATE database employee;

USE employee;

CREATE TABLE employees(
	e_id INT primary key auto_increment,
	e_first_name varchar(50),
    e_last_name varchar(50),
    e_address varchar(100),
    d_id INT
);

CREATE TABLE department(
		d_id INT primary key auto_increment,
        d_name varchar(50),
        s_id INT
);

CREATE TABLE skill(
	s_id INT primary key auto_increment,
    s_name varchar(50)
);

CREATE TABLE map(
	m_id INT primary key auto_increment,
    e_id INT,
    s_id INT
);

INSERT INTO employees(e_first_name, e_last_name, e_address, d_id)
VALUES 
	("Rahul", "Sharma", "Thane", 1),
    ("Kunal", "Kade", "Mumbai", 3),
    ("Karan", "Singh", "Pune", 2),
    ("Abhi", "Gupta", "Thane", 5),
    ("Omkar", "Parab", "Dadar", 4), 
    ("Gita", "Patil", "New Mumbai", 3),
    ("Ankita", "Singh", "Thane", 4),
    ("Ankit", "Pal", "Pune", 2),
    ("Nitin", "Shinde", "New Mumbai", 3),
    ("Sunita", "Patil", "Mumbai", 5);
    
SELECT *
FROM employees;

INSERT INTO department(d_name, s_id)
VALUES
	("HR", 3),
    ("Marketing", 1),
    ("IT", 2),
    ("Finance", 4),
    ("Sale", 1);
    
SELECT *
FROM department;

INSERT INTO skill(s_name)
VALUES 
    ("Analytics"),
    ("Programming"),
	("Communication"),
    ("CRM"),
    ("SEO"),
    ("SMA"),
    ("Creativity"),
    ("Leadership"),
    ("Cybersecurity"),
    ("Excel"),
    ("Networking"),
    ("Negotiation"),
    ("DBMS"),
    ("Accounting");

SELECT *
FROM skill;

INSERT INTO map(e_id, s_id)
VALUES
	(1, 1),
    (1, 4),
    (1, 3),
    (2, 1),
    (2, 6),
    (2, 13),
    (2, 10),
    (3, 2),
    (3, 4),
    (4, 4),
    (5, 8),
    (5, 9),
    (6, 7),
    (6, 8),
    (6, 11),
    (7, 1),
    (8, 10),
    (8, 12),
    (9, 14),
    (9, 11),
    (9, 13),
    (9, 12),
    (10, 1),
    (10, 5);

SELECT *
FROM map;

ALTER TABLE employees
ADD CONSTRAINT fk_employees_department
FOREIGN KEY (d_id)
REFERENCES department(d_id);

ALTER TABLE department
ADD CONSTRAINT fk_department_skill
FOREIGN KEY (s_id)
REFERENCES skill(s_id);

ALTER TABLE map
ADD CONSTRAINT fk_map_skill
FOREIGN KEY (s_id)
REFERENCES skill(s_id);

ALTER TABLE map
ADD CONSTRAINT fk_map_employees
FOREIGN KEY (e_id)
REFERENCES employees(e_id);

