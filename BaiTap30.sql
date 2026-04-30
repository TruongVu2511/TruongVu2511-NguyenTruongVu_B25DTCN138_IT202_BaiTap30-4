create database school;
use school;

create table teachers(
    id int auto_increment primary key,
    full_name varchar(100),
    salary int
);

create table courses(
    id int auto_increment primary key,
    course_name varchar(100),
    teacher_id int,
    credits int,
    tuition_fee int,
    foreign key (teacher_id) references teachers(id)
);

create table students(
    id int auto_increment primary key,
    full_name varchar(100),
    date_of_birth date,
    gender varchar(10)
);

create table enrollments(
    id int auto_increment primary key,
    student_id int,
    course_id int,
    date date,
    score float,
    foreign key (student_id) references students(id),
    foreign key (course_id) references courses(id)
);

insert into teachers(full_name, salary) values
('Nguyen Van A', 1000),
('Tran Thi B', 1200),
('Le Van C', 1100);

insert into courses(course_name, teacher_id, credits, tuition_fee) values
('IT cơ bản', 1, 3, 500),
('Lập trình C', 1, 4, 600),
('Cơ sở dữ liệu', 2, 3, 550),
('Mạng máy tính', 2, 3, 500),
('Toán cao cấp', 3, 4, 650),
('Chưa phân công', null, 2, 400);

insert into students(full_name, date_of_birth, gender) values
('SV1','2000-01-01','Nam'),
('SV2','2000-02-02','Nữ'),
('SV3','2000-03-03','Nam'),
('SV4','2000-04-04','Nữ'),
('SV5','2000-05-05','Nam'),
('SV6','2000-06-06','Nữ'),
('SV7','2000-07-07','Nam'),
('SV8','2000-08-08','Nữ'),
('SV9','2000-09-09','Nam'),
('SV10','2000-10-10','Nữ');

insert into enrollments(student_id, course_id, date, score) values
(1,1,'2024-01-01',8),
(2,1,'2024-01-02',7),
(3,2,'2024-01-03',9),
(4,2,'2024-01-04',null),
(5,3,'2024-01-05',6),
(6,3,'2024-01-06',7),
(7,4,'2024-01-07',8),
(8,4,'2024-01-08',null),
(9,5,'2024-01-09',9),
(10,5,'2024-01-10',10),
(1,2,'2024-01-11',7),
(2,3,'2024-01-12',8),
(3,4,'2024-01-13',6),
(4,5,'2024-01-14',7),
(5,1,'2024-01-15',8);

update teachers
set salary = salary * 1.1
where id in (
    select teacher_id from courses
    where course_name like '%IT%'
);