
create table Course_info
(CourseId int identity(1,1)primary key not null,Coursename nvarchar(50),Credits int, CreatedDate DATETIME DEFAULT GETDATE())

insert into Course_info(Coursename,Credits)values('Introduction to Programming',3),('Data Structures and Algorithms',3),
('Database Management Systems',3),('Web Development',2),('Artificial Intelligence',1.5),('Cloud Computing',1.5)

select * from Course_info

create table Depertment_info
(DeptId int identity(1,1)primary key not null, DeptName nvarchar(50), Location varchar(100))

insert into Depertment_info(DeptName,Location)values('CSE','BUBT'),('EEE','BUBT'),('EEE','BUBT'),('CSE','BUBT'),('CIVIL','BUBT')

select * from Depertment_info

create table Student_info
(StudentId int identity(250801,1)not null, StudentName nvarchar(100),Course int FOREIGN KEY REFERENCES Course_info(CourseId),
DateOfBirth date, PhoneNumber varchar(11), Email nvarchar(100), Depertment int foreign key references Depertment_info(DeptId))

ALTER TABLE Student_info
ADD StudentId int identity(250801,1)not null;

ALTER TABLE Student_info
drop column StudentId;

select * from Student_info

SELECT StudentId
FROM Student_info
ORDER BY StudentId DESC;


insert into Student_info
(StudentName,Course,PhoneNumber,Email,Depertment)values
('maruf',4,01322890788,'maruf@gmail.com',4)

UPDATE Student_info
SET RegistrationDate = '2025-08-04'
WHERE StudentId = 250801;





