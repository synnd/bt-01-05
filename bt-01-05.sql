create database university_management;
use university_management;

-- bảng teachers
create table teachers (
    id int auto_increment primary key,
    full_name varchar(100) not null,
    salary decimal(12,2) not null check (salary > 0)
);

-- bảng courses
create table courses (
    id int auto_increment primary key,
    course_name varchar(100) not null,
    teacher_id int,
    credits int not null check (credits > 0),
    tuition_fee decimal(12,2) not null check (tuition_fee > 0),
    foreign key (teacher_id) references teachers(id)
);

-- bảng students
create table students (
    id int auto_increment primary key,
    full_name varchar(100) not null,
    date_of_birth date not null,
    gender varchar(10) not null check (gender in ('male', 'female', 'other'))
);

-- bảng enrollments
create table enrollments (
    id int auto_increment primary key,
    student_id int not null,
    course_id int not null,
    enrollment_date date not null,
    score decimal(4,2) check (score between 0 and 10),
    foreign key (student_id) references students(id),
    foreign key (course_id) references courses(id)
);

insert into teachers (full_name, salary) values
('Nguyễn Văn An', 15000000),
('Trần Thị Bình', 18000000),
('Lê Quang Huy', 20000000);

-- dữ liệu courses
insert into courses (course_name, teacher_id, credits, tuition_fee) values
('SQL Cơ Bản', 1, 3, 2500000),
('Lập Trình Web', 1, 4, 3200000),
('Cấu Trúc Dữ Liệu', 2, 4, 3500000),
('Mạng Máy Tính', 2, 3, 2800000),
('Trí Tuệ Nhân Tạo', 3, 4, 4000000),
('An Toàn Thông Tin', null, 3, 3000000);

-- dữ liệu students
insert into students (full_name, date_of_birth, gender) values
('Phạm Minh Đức', '2004-01-15', 'male'),
('Nguyễn Thu Hà', '2004-03-22', 'female'),
('Trần Quang Vinh', '2003-07-10', 'male'),
('Lê Thị Mai', '2004-09-05', 'female'),
('Hoàng Gia Bảo', '2003-12-18', 'male'),
('Vũ Ngọc Anh', '2004-06-30', 'female'),
('Đoàn Thành Nam', '2004-11-11', 'male'),
('Bùi Khánh Linh', '2003-08-25', 'female'),
('Đặng Đức Mạnh', '2004-04-17', 'male'),
('Trương Yến Nhi', '2003-10-09', 'female');
-- dữ liệu enrollments
insert into enrollments (student_id, course_id, enrollment_date, score) values
(1, 1, '2025-01-10', 8.5),
(1, 2, '2025-01-12', 7.8),
(2, 1, '2025-01-11', 9.0),
(2, 3, '2025-01-15', 8.7),
(3, 2, '2025-01-13', 6.9),
(3, 4, '2025-01-18', 7.5),
(4, 3, '2025-01-20', 8.2),
(5, 5, '2025-01-21', 9.3),
(6, 1, '2025-01-22', 7.1),
(7, 6, '2025-01-23', null),
(8, 4, '2025-01-24', 8.8),
(8, 5, '2025-01-25', 9.1),
(9, 2, '2025-01-26', 6.5),
(10, 6, '2025-01-27', null),
(10, 3, '2025-01-28', 7.9);

-- -- 1. danh sách tất cả khóa học kèm giảng viên kể cả chưa có giảng viên
select c.id, c.course_name, t.full_name 'Tên giảng viên'
from courses c
left join teachers t on c.teacher_id = t.id;

-- 2 danh sách sinh viên sinh năm 2005
select full_name, date_of_birth , gender
from students
where year(date_of_birth) = 2005;
-- 3. bảng điểm môn 'Lập trình Web'
select s.id 'ID',
       s.full_name 'Tên sinh viên',
       e.score 'Điểm'
from enrollments e
join students s on e.student_id = s.id
join courses c on e.course_id = c.id
where c.course_name = 'Lập trình Web'
order by e.score desc;

-- 4. báo cáo tổng hợp toàn trung tâm
select s.full_name 'Tên sinh viên',
       c.course_name 'Tên khóa học',
       t.full_name 'Tên giảng viên'
from enrollments e
join students s on e.student_id = s.id
join courses c on e.course_id = c.id
left join teachers t on c.teacher_id = t.id
order by s.full_name, c.course_name;