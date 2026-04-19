DROP DATABASE IF EXISTS OnlineLearningSystem;
CREATE DATABASE OnlineLearningSystem;
USE OnlineLearningSystem;

CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(200) NOT NULL,
    Description TEXT,
    SessionCount INT CHECK (SessionCount > 0),
    InstructorID INT,
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

CREATE TABLE Student (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    BirthDate DATE,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollDate DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    UNIQUE (StudentID, CourseID)
);

CREATE TABLE Result (
    ResultID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    MidtermScore DECIMAL(4,2) CHECK (MidtermScore BETWEEN 0 AND 10),
    FinalScore DECIMAL(4,2) CHECK (FinalScore BETWEEN 0 AND 10),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    UNIQUE (StudentID, CourseID)
);

-- thêm giảng viên
INSERT INTO Instructor (FullName, Email) VALUES 
('Nguyen Van Cuong', 'dnwbuke@gmail.com'),
('Tran Thi Hao', 'HGAWVDJ@gmail.com'),
('Zàng A Giật', 'cewqqC@gmail.com'),
('Pham Minh Nghĩa', 'sacfweaq@gmail.com'),
('Hoang Anh Nam', 'dschjdchbs@gmail.com');

-- thêm khóa học
INSERT INTO Course (CourseName, Description, SessionCount, InstructorID) VALUES 
('MYSQL Cơ bản', 'Học về truy vấn dữ liệu', 18, 1),
('Javacore', 'Lập trình hướng đối tượng', 20, 2),
('HTML CSS', 'Xây dựng giao diện', 19, 3),
('Python', 'Phân tích dữ liệu', 24, 4),
('AI', 'Trí tuệ nhân tạo', 16, 5);

-- thêm sinh viên
INSERT INTO Student (FullName, BirthDate, Email) VALUES 
('Hà Thị Hồng', '2003-01-15', 'ewdniufb@gmail.com'),
('Nguyễn Văn Thường', '2003-05-20', 'fewrvggv@gmail.com'),
('Trương Thị Quỳnh Giao', '2002-11-30', 'vqervevr@gmail.com'),
('Phạm Thị Ánh Tuyết', '2004-02-10', 'vqervv@gmail.com'),
('Phạm Thu Hà', '2003-08-25', 'vq3rvgrv42@gmail.com');

-- thêm dữ liệu đăng ký học
INSERT INTO Enrollment (StudentID, CourseID, EnrollDate) VALUES 
(1, 1, '2024-01-10'),
(1, 2, '2024-01-10'),
(2, 1, '2024-01-11'),
(3, 3, '2024-01-12'),
(4, 5, '2024-01-15');

-- thêm dữ liệu học
INSERT INTO Result (StudentID, CourseID, MidtermScore, FinalScore) VALUES 
(1, 1, 8.5, 9.0),
(1, 2, 7.0, 8.0),
(2, 1, 6.5, 7.5),
(3, 3, 9.0, 9.5),
(4, 5, 5.0, 6.0);

-- cập nhật email sinh viên
UPDATE Student SET Email = 'thangngu@gmail.com' WHERE StudentID = 1;

-- cập nhật mô tả khoas học
UPDATE Course SET Description = 'Lập trình javacore' WHERE CourseID = 2;

-- cập nhật điểm cuối kỳ
UPDATE Result SET FinalScore = 9.8 WHERE StudentID = 1 AND CourseID = 1;

-- xóa kết quả học tập
DELETE FROM Result WHERE StudentID = 4 AND CourseID = 5;

-- sóa 1 lượt đăng ký
DELETE FROM Enrollment WHERE StudentID = 4 AND CourseID = 5;

-- danh sách sinh viên
SELECT * FROM Student;

-- danh sách giảng viên
SELECT * FROM Instructor;

-- danh sách khóa học
SELECT * FROM Course;

-- đăng ký khóa học
SELECT E.EnrollmentID, S.FullName AS StudentName, C.CourseName, E.EnrollDate
FROM Enrollment E
JOIN Student S ON E.StudentID = S.StudentID
JOIN Course C ON E.CourseID = C.CourseID;

-- đanh giá kết quả
SELECT R.ResultID, S.FullName AS StudentName, C.CourseName, R.MidtermScore, R.FinalScore
FROM Result R
JOIN Student S ON R.StudentID = S.StudentID
JOIN Course C ON R.CourseID = C.CourseID;