
create database student_task_manager;
create table students 
(
student_id int primary key auto_increment,
first_name varchar(100),
last_name varchar(100),
gender varchar(20),
mobile_number varchar(50),
email varchar(50),
course_name varchar(100),
admission_date date
);
use student_task_manager;
insert into students
(
	first_name,
    last_name,
    gender,
    mobile_number,
    email,
    course_name,
    admission_date
)
values
(
	'Rahul',
    'Patil',
    'Male',
    '486905633',
    'rahul@test.com',
    'Python',
    curdate()
);
select * from students;
insert into students
(
	first_name,
    last_name,
    gender,
    mobile_number,
    email,
    course_name,
    admission_date
)
values
(
	'Apurva',
    'Patil',
    'Female',
    '486905633',
    'ap@test.com',
    'Python',
    curdate()
);
select * from students;
insert into students
(
	first_name,
    last_name,
    gender,
    mobile_number,
    email,
    course_name,
    admission_date
)
values
(
	'siddhi',
    'Patil',
    'Female',
    '486905633',
    'sp@test.com',
    'Java',
    curdate()
);
select * from students;


use student_task_manager;

create table attendance
(
	attendance_id INT PRIMARY KEY AUTO_INCREMENT,
	student_id INT,
	attendance_date DATE,
    attendance_status VARCHAR(20),
    remark TEXT,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);
show tables;


USE student_task_manager;


SHOW TABLES;



SELECT * FROM attendance;

create table tasks
(
	task_id int auto_increment primary key,
    task_name varchar(100) not null,
    due_date date,
    maximum_marks int not null default 100,
    task_description text
);

show tables;

describe tasks;

CREATE TABLE student_tasks
(
    student_task_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    task_id INT,
    marks_obtained INT,
    submission_date DATE,
    submission_status VARCHAR(50),
    remarks text,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),
    FOREIGN KEY (task_id)
    REFERENCES tasks(task_id)
);

CREATE TABLE users
(
	user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100),
    password VARCHAR(100),
    full_name VARCHAR(200)
);
    
INSERT INTO users
(
	username,
	password,
	full_name
)
VALUES
(
	'admin',
    'admin123',
    'System Adminstrator'
);








