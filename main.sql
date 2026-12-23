-- CREATE TABLE department(
--         department_id SERIAL PRIMARY KEY,
--         department_name VARCHAR(50) NOT NULL
-- );

-- INSERT INTO department(department_name)
-- VALUES
-- ('Sales'),
-- ('Support'),
-- ('Warehouse');

-- INSERT INTO department(department_id,department_name)
-- VALUES
-- (4,'Backend'); 

-- SELECT * FROM department; 

CREATE TABLE employee(
        employee_id SERIAL PRIMARY KEY,
        first_name VARCHAR(50) NOT NULL,
        last_name VARCHAR(50) NOT NULL,
        email VARCHAR(150) NOT NULL UNIQUE,
        phone VARCHAR(20),
        bio TEXT,
        job_title VARCHAR(50) NOT NULL,
        salary INT NOT NULL CHECK ( salary > 0 ),
        is_active BOOLEAN NOT NULL DEFAULT TRUE,
        hire_date DATE NOT NULL,
        last_login TIMESTAMP,
        employee_status VARCHAR(20) NOT NULL CHECK ( employee_status IN ( 'active' , 'on leave' , 'terminated' ) ),
        created_at TIMESTAMP NOT NULL DEFAULT now(),
        department_id INT REFERENCES department(department_id),
        manager_id INT REFERENCES employee(employee_id) -- Self referencing in its own table
);

INSERT INTO employee (
    first_name,
    last_name,
    email,
    phone,
    bio,
    job_title,
    salary,
    is_active,
    hire_date,
    last_login,
    employee_status,
    department_id,
    manager_id
)
VALUES
('Rahul', 'Sharma', 'rahul@example.com', '9000000001',
 'Experienced software engineer', 'Engineering Manager',
 95000, TRUE, '2021-04-12', NOW(), 'active', NULL, NULL),

('Priya', 'Verma', 'priya@example.com', '9000000002',
 'Manages recruitment', 'HR Manager',
 75000, TRUE, '2022-06-15', NOW(), 'active', NULL, NULL),

('Amit', 'Singh', 'amit@example.com', '9000000003',
 'Python and FastAPI developer', 'Backend Developer',
 65000, TRUE, '2023-01-10', NOW(), 'active', NULL, NULL),

('Neha', 'Gupta', 'neha@example.com', '9000000004',
 'React developer', 'Frontend Developer',
 60000, TRUE, '2023-03-20', NOW(), 'active', NULL, NULL),

('Karan', 'Mehta', 'karan@example.com', '9000000005',
 'Works with machine learning models', 'ML Engineer',
 85000, TRUE, '2022-08-25', NOW(), 'active', NULL, NULL),

('Anjali', 'Yadav', 'anjali@example.com', '9000000006',
 'Creates dashboards and reports', 'Data Analyst',
 55000, TRUE, '2024-02-12', NOW(), 'on leave', NULL, NULL),

('Rohit', 'Kumar', 'rohit@example.com', '9000000007',
 'Manages cloud infrastructure', 'DevOps Engineer',
 80000, TRUE, '2022-11-05', NOW(), 'active', NULL, NULL),

('Sneha', 'Patel', 'sneha@example.com', '9000000008',
 'Designs user interfaces', 'UI/UX Designer',
 50000, TRUE, '2024-05-18', NOW(), 'active', NULL, NULL),

('Arjun', 'Malhotra', 'arjun@example.com', '9000000009',
 'Former sales executive', 'Sales Executive',
 40000, FALSE, '2021-09-10', NULL, 'terminated', NULL, NULL),

('Kunal', 'Sharma', 'kunal@example.com', '9000000010',
 'Interested in AI and backend development', 'Software Intern',
 25000, TRUE, '2026-12-01', NOW(), 'active', NULL, NULL);

INSERT INTO employee(first_name,
    last_name,
    email,
    job_title,
    salary,
    hire_date,
    employee_status,
    department_id,manager_id) 
VALUES
('Sweta','Sharma','jsdgfshj@gmail.com','AI',20000,'2026-12-01','active',1,3);

ALTER TABLE employee
ADD COLUMN internal_note VARCHAR(100) NOT NULL DEFAULT 'N/A' ;

ALTER TABLE employee
RENAME COLUMN internal_note TO hr_note;

ALTER TABLE employee
DROP COLUMN hr_note;

 SELECT * FROM employee;