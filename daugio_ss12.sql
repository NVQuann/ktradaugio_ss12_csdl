CREATE DATABASE StudentDB;
USE StudentDB;

-- 1. Bảng Khoa
CREATE TABLE Department (
    DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- 2. Bảng SinhVien
CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 3. Bảng MonHoc
CREATE TABLE Course (
    CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

-- 4. Bảng DangKy
CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2), 
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');

insert into Course 
values 
('C00001', 'Database Systems', 3),
('C00002', 'Java', 2),
('C00003', 'Design', 4);

insert into Enrollment
values 
('S00002', 'C00001', 7.5),
('S00001', 'C00002', 8.5),
('S00003', 'C00002', 6.5),
('S00001', 'C00003', 7.0);

-- Phần a
-- Câu 1
create view ViewStudentBasic as
	select Student.StudentID, Student.FullName, Department.DeptName
    from Student
    join Department on Student.DeptID = Department.DeptID;
    
-- Câu 2
create index idxFullName on Student(FullName);

-- Câu 3
DELIMITER // 
create procedure GetStudentsIT()
begin
	select Student.StudentID, Student.FullName, Student.Gender, Student.BirthDate, Department.DeptName
	from Student 
    join Department on Student.DeptID = Department.DeptID
    where Department.DeptName ='Information Technology';
end //
DELIMITER ;

call GetStudentsIT();

-- Phần b
-- Câu 4 
-- a
create view ViewStudentCountByDept as
select Department.DeptName, count(Student.StudentID) as 'TotalStudents'
from Department
left join Student on Department.DeptID = Student.DeptID
group by Department.DeptName;
-- b
select * from ViewStudentCountByDept
where TotalStudents = (select max(TotalStudents) from ViewStudentCountByDept);

-- Câu 5 
-- a
DELIMITER // 
create procedure GetTopScoreStudent(in varCourseID VARCHAR(6))
begin
	select Student.StudentID, Student.FullName, Enrollment.Score, Course.CourseName
    from Enrollment
    join Student on Enrollment.StudentID = Student.StudentID
    join Course on Enrollment.CourseID = Course.CourseID
    where Enrollment.CourseID = varCourseID and Enrollment.Score = (select max(Score) from Enrollment where CourseID = varCourseID);

end //
DELIMITER ;

-- b 
call GetTopScoreStudent('C00001');

-- Câu 6
-- a 
create view ViewITEnrollmentDB as 
select Enrollment.StudentID, Enrollment.CourseID, Enrollment.Score
from Enrollment
join Student on Enrollment.StudentID = Student.StudentID
join Course on Enrollment.CourseID = Course.CourseID
where Enrollment.CourseID = 'C00001' with check option;

-- b 
DELIMITER // 
create procedure UpdateScoreITDB (in varStudentID VARCHAR(6), INOUT inoutNewScore DECIMAL(4,2))
begin
	select 

end //
DELIMITER ;


    