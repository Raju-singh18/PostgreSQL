
create table students(
student_id serial primary key,
name varchar(50),
email varchar(100),
phone varchar(10),
city varchar(50),
);
Alter table students add column gender varchar(10);

insert into students(name, email, phone, city, gender)
values
 ('Neha Yadav', 'neha.yadav@gmail.com', '9876543215', 'Pune', 'Female'),
('Karan Mishra', 'karan.mishra@gmail.com', '9876543216', 'Mumbai', 'Male'),
('Anjali Patel', 'anjali.patel@gmail.com', '9876543217', 'Ahmedabad', 'Female'),
('Vikas Singh', 'vikas.singh@gmail.com', '9876543218', 'Patna', 'Male'),
('Pooja Sharma', 'pooja.sharma@gmail.com', '9876543219', 'Hyderabad', 'Female'),
('Saurabh Jain', 'saurabh.jain@gmail.com', '9876543220', 'Indore', 'Male'),
('Nisha Verma', 'nisha.verma@gmail.com', '9876543221', 'Bhopal', 'Female'),
('Deepak Yadav', 'deepak.yadav@gmail.com', '9876543222', 'Varanasi', 'Male'),
('Komal Gupta', 'komal.gupta@gmail.com', '9876543223', 'Chandigarh', 'Female'),
('Tarun Mehta', 'tarun.mehta@gmail.com', '9876543224', 'Gurugram', 'Male'),
('Simran Kaur', 'simran.kaur@gmail.com', '9876543225', 'Amritsar', 'Female'),
('Akash Pandey', 'akash.pandey@gmail.com', '9876543226', 'Ranchi', 'Male'),
('Meena Joshi', 'meena.joshi@gmail.com', '9876543227', 'Dehradun', 'Female'),
('Arjun Saxena', 'arjun.saxena@gmail.com', '9876543228', 'Nagpur', 'Male'),
('Ritika Kapoor', 'ritika.kapoor@gmail.com', '9876543229', 'Surat', 'Female');

select * from students;

create table courses(
course_id serial primary key,
course_name varchar(100),
price Decimal(10,2),
duration_months int
);

INSERT INTO courses (course_name, price, duration_months)
VALUES
('Java Programming', 5000.00, 3),
('Python Programming', 6000.00, 3),
('C Programming', 3500.00, 2),
('C++ Programming', 4000.00, 2),
('Data Structures & Algorithms', 8000.00, 4),
('Web Development', 10000.00, 5),
('HTML & CSS', 2500.00, 1),
('JavaScript', 4500.00, 2),
('React JS', 7000.00, 3),
('Node.js & Express.js', 7500.00, 3),
('MERN Stack', 18000.00, 6),
('PostgreSQL', 4000.00, 2),
('MongoDB', 4500.00, 2),
('SQL & Database Design', 5000.00, 2),
('Data Science with Python', 15000.00, 6),
('Machine Learning', 18000.00, 6),
('Artificial Intelligence', 20000.00, 8),
('AWS Cloud Practitioner', 12000.00, 3),
('Docker & Kubernetes', 14000.00, 4),
('DevOps', 18000.00, 6);

select * from courses;

create table enrollments(
enrollemnt_id serial primary key,
student_id int references students(student_id),
course_id int references courses(course_id),
enrollment_date Date,
total_fee Decimal(10,2),
paid_fee Decimal(10,2),
due_fee Decimal(10,2),
payment_status varchar(20)
)

INSERT INTO enrollments
(student_id, course_id, enrollment_date, total_fee, paid_fee, due_fee, payment_status)
VALUES
(1, 1, '2025-01-10', 5000.00, 5000.00, 0.00, 'Paid'),
(1, 9, '2025-02-15', 7000.00, 4000.00, 3000.00, 'Partial'),

(2, 2, '2025-01-18', 6000.00, 6000.00, 0.00, 'Paid'),
(2, 12, '2025-03-05', 4000.00, 2000.00, 2000.00, 'Partial'),

(3, 5, '2025-02-10', 8000.00, 8000.00, 0.00, 'Paid'),
(3, 11, '2025-04-01', 18000.00, 10000.00, 8000.00, 'Partial'),

(4, 3, '2025-02-20', 3500.00, 3500.00, 0.00, 'Paid'),
(4, 14, '2025-05-12', 5000.00, 0.00, 5000.00, 'Pending'),

(5, 6, '2025-03-01', 10000.00, 10000.00, 0.00, 'Paid'),
(5, 19, '2025-06-10', 14000.00, 7000.00, 7000.00, 'Partial'),

(6, 10, '2025-03-18', 7500.00, 5000.00, 2500.00, 'Partial'),
(6, 13, '2025-05-25', 4500.00, 4500.00, 0.00, 'Paid'),

(7, 7, '2025-04-05', 2500.00, 2500.00, 0.00, 'Paid'),
(7, 18, '2025-06-15', 12000.00, 0.00, 12000.00, 'Pending'),

(8, 8, '2025-04-20', 4500.00, 4500.00, 0.00, 'Paid'),
(8, 15, '2025-07-01', 15000.00, 10000.00, 5000.00, 'Partial'),

(9, 16, '2025-05-05', 18000.00, 18000.00, 0.00, 'Paid'),
(9, 20, '2025-07-12', 18000.00, 9000.00, 9000.00, 'Partial'),

(10, 4, '2025-05-20', 4000.00, 4000.00, 0.00, 'Paid'),
(10, 17, '2025-08-01', 20000.00, 0.00, 20000.00, 'Pending');

select * from enrollments;

-- Display all students.
Select * from students;

-- 2. Display all courses.
select * from courses;
-- 3. Display all enrollments.
select * from enrollments;
-- 4. Show only student names and cities.
select name, city from students;
-- 5. Show all female students.
select * from students where gender='Female';
-- 6. Show all male students.
select * from students where gender='Male';
-- 7. Display students from Delhi.
select * from students where city='Delhi';
-- 8. Display courses costing more than ₹5000.
select * from courses where price > 5000;
-- 9. Display courses lasting more than 3 months.
select * from courses where duration_months > 3;
-- 10. Display students whose names start with 'A'.
select * from students where name like 'A%';

-- Find enrollments where payment is pending.
select * from enrollments where Payment_status='Pending'

-- Show courses sorted by highest price.
select * from courses order by price desc

-- Show students sorted alphabetically.
select * from students order by name asc;

-- Show top 5 most expensive courses.
select * from courses order by price desc limit 5;

-- Show the cheapest course.
select * from courses order by price asc limit 1;

-- Count total students.
select count(*) as total_students from students;

-- Count male and female students.
select gender, count(*) from students group by gender;

-- Find highest course price.
select max(price) from courses;

-- Find lowest course price.
select min(price) from courses;

-- Find total fees collected.
select sum(paid_fee) from enrollments;

-- Count students city-wise.
select city, count(*) from students group by city;

-- Count enrollments by payment status.
select payment_status, count(*) from enrollments group by payment_status;

-- Total due fees by payment status.
select payment_status, sum(due_fee) from enrollments group by payment_status;

-- Average course duration.
select avg(duration_months) as Average_course_duration from courses;

-- Show student names with purchased course names.
select name,course_name 
from students,courses, enrollments 
where students.student_id=enrollments.student_id 
and courses.course_id = enrollments.course_id;

select name, course_name from students 
inner join enrollments on (students.student_id=enrollments.student_id)
inner join courses on (courses.course_id = enrollments.course_id);

-- Show student name, city, and course name.
select name,city, course_name from students 
inner join enrollments on (students.student_id=enrollments.student_id)
inner join courses on (courses.course_id = enrollments.course_id);

-- Show student name and payment status.
select name, payment_status from students 
inner join enrollments on students.student_id = enrollments.student_id;

-- Show student name, course name, total fee, paid fee, and due fee.
select name,course_name, total_fee, paid_fee, due_fee from students 
inner join enrollments on students.student_id = enrollments.student_id
inner join courses on courses.course_id = enrollments.course_id;

-- Show all students even if they did not buy any course
select * from students
left join enrollments on
students.student_id=enrollments.student_id;

-- Find students who have not purchased any course.
select * from students
left outer join enrollments on
students.student_id=enrollments.student_id
where enrollments.enrollment_id is null;

-- rename column
alter table enrollments rename enrollemnt_id to enrollment_id;

-- Count courses purchased by each student.
select students.name, count(enrollments.student_id) as total_course from students
left join enrollments on students.student_id=enrollments.student_id 
group by students.student_id, enrollments.student_id;

-- Count students enrolled in each course.
select courses.course_name, count(enrollments.student_id) as total_students from courses
left join enrollments on courses.course_id=enrollments.student_id
group by courses.course_id , enrollments.student_id;

-- Find total revenue generated by each course.
select courses.course_name,sum(enrollments.paid_fee) as revenue from courses
left join enrollments on courses.course_id=enrollments.course_id
group by courses.course_id, enrollments.course_id;

-- Find courses with more than 1 student.
select courses.course_name, count(enrollments.student_id) as total_students from courses
left join enrollments on courses.course_id=enrollments.student_id
group by courses.course_id , enrollments.student_id having count(enrollments.student_id) > 1;

-- Find students who purchased more than 1 course.
select students.name, count(enrollments.student_id) as total_course from students
inner join enrollments on students.student_id=enrollments.student_id 
group by students.student_id, enrollments.student_id having count(enrollments.student_id)>1 ;

-- Find the most expensive course.
select max(course_name) from courses;

-- Find the second highest course price.
select max(price) as Second_highest_price from courses
where price <(select max(price) as First_highest_price from courses)

-- Find students with the highest due fee.
select students.name, enrollments.due_fee from students
inner join enrollments on
students.student_id=enrollments.student_id 
where enrollments.due_fee=(select max(due_fee) from enrollments);

-- Find courses whose price is above average.
select course_name,price from courses
where price > (select avg(price) from courses);

-- Students whose name starts with 'R'.
select name from students where name like 'R%';

-- Courses containing 'Java'.
select course_name from courses 
where course_name like '%Java%';

-- Students from Delhi, Noida, or Pune.
select * from students where city in ('Delhi','Noida','Pune')

-- Courses priced between ₹5,000 and ₹10,000.
select * from courses where price between 5000.00 and 10000.00;

-- How many students fully paid their fees?
select count(students.name) from students 
inner join enrollments
on students.student_id=enrollments.student_id
where enrollments.payment_status='Paid'

-- What is the total outstanding due amount?
select sum(due_fee) as total_fee from enrollments;

-- Which course generated the highest revenue?
select courses.course_name, sum(enrollments.paid_fee) as total_revenue from courses
inner join enrollments on
courses.course_id = enrollments.course_id
group by courses.course_name 
order by total_revenue desc limit 1;

-- Which city has the highest number of students?
select students.city, count(enrollments.student_id) as total_students from students
inner join enrollments
on students.student_id = enrollments.student_id
group by students.city
order by total_students desc limit 1;

-- List students with partial payments only.
select students.name, enrollments.payment_status from students inner join
enrollments on students.student_id=enrollments.student_id
where enrollments.payment_status='Partial'

-- Show students who enrolled after '2025-05-01'.
select students.name, enrollments.enrollment_date from students inner join
enrollments on students.student_id=enrollments.student_id
where enrollments.enrollment_date > '2025-05-01'

-- Find courses with no enrollments.
select students.name, enrollments.enrollment_id from students left join
enrollments on students.student_id=enrollments.student_id
where enrollment_id is null;

-- Find students who bought both C Programming and C++ Programming courses.
select students.name from students
inner join enrollments
on students.student_id=enrollments.student_id
inner join courses
on courses.course_id=enrollments.course_id
WHERE courses.course_name IN ('Java Programming', 'React JS')
GROUP BY students.student_id, students.name
HAVING COUNT(DISTINCT courses.course_name) = 2;

-- Show monthly enrollment count.
SELECT EXTRACT(MONTH FROM enrollment_date) AS month,
       COUNT(*) AS total_enrollments
FROM enrollments
GROUP BY EXTRACT(MONTH FROM enrollment_date)
ORDER BY month;



-- !Note
-- Which method should you use?
-- For interviews: EXTRACT() and DATE_TRUNC() are the most commonly expected PostgreSQL solutions.
-- For reports: TO_CHAR() produces more readable month names.
-- For real applications: DATE_TRUNC() is often preferred because it groups by actual date values and sorts naturally.
