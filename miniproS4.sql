-- Tạo Database
DROP DATABASE IF EXISTS ELearningSystem;
CREATE DATABASE ELearningSystem CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ELearningSystem;

-- 1. Bảng Sinh viên
CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    dob DATE,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- 2. Bảng Giảng viên (Instructor / Teacher)
CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- 3. Bảng Khóa học (Course)
CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(150) NOT NULL,
    short_description TEXT,
    total_sessions INT CHECK (total_sessions > 0),
    instructor_id INT, -- Khóa ngoại trỏ về Giảng viên
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

-- 4. Bảng Đăng ký học (Enrollment)
CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    enroll_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    -- Khóa chính kết hợp: Đảm bảo 1 SV không đăng ký trùng 1 khóa học
    PRIMARY KEY (student_id, course_id), 
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- 5. Bảng Kết quả học tập (Result / Score)
CREATE TABLE Result (
    student_id INT,
    course_id INT,
    midterm_score DECIMAL(4,2) CHECK (midterm_score >= 0 AND midterm_score <= 10),
    final_score DECIMAL(4,2) CHECK (final_score >= 0 AND final_score <= 10),
    -- Khóa chính kết hợp: Đảm bảo 1 SV chỉ có 1 bảng điểm cho 1 khóa học
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- Thêm 5 Giảng viên
INSERT INTO Instructor (full_name, email) VALUES
('Trần Văn Thầy', 'thaytran@edu.vn'),
('Lê Thị Cô', 'cole@edu.vn'),
('Phạm Mentor', 'mentor.pham@edu.vn'),
('Nguyễn Tiến Sĩ', 'tiensi.nguyen@edu.vn'),
('Hoàng Giáo Sư', 'giaosu.hoang@edu.vn');

-- Thêm 5 Sinh viên
INSERT INTO Student (full_name, dob, email) VALUES
('Lương Huy', '2004-05-15', 'huy.luong@student.vn'),
('Nguyễn Văn A', '2003-10-20', 'nva@student.vn'),
('Trần Thị B', '2005-01-11', 'ttb@student.vn'),
('Lê Hoàng C', '2004-08-08', 'lhc@student.vn'),
('Phạm Mai D', '2003-12-25', 'pmd@student.vn');

-- Thêm 5 Khóa học
INSERT INTO Course (course_name, short_description, total_sessions, instructor_id) VALUES
('Cơ sở dữ liệu SQL', 'Học truy vấn từ cơ bản đến nâng cao', 15, 3),
('Lập trình Backend', 'Xây dựng API với Node.js', 20, 1),
('Lập trình Frontend', 'ReactJS thực chiến', 20, 2),
('Cấu trúc dữ liệu', 'Nền tảng thuật toán', 12, 4),
('Thiết kế UI/UX', 'Figma cho người mới', 10, 5);

-- Thêm lượt đăng ký học (Sinh viên 1 đăng ký 2 khóa, v.v...)
INSERT INTO Enrollment (student_id, course_id) VALUES
(1, 1), (1, 2), -- Huy học SQL và Backend
(2, 1), (2, 3), -- Sinh viên A học SQL và Frontend
(3, 4), (4, 5), (5, 1);

-- Thêm kết quả học tập (Chưa thi thì để NULL, đã thi thì nhập điểm)
INSERT INTO Result (student_id, course_id, midterm_score, final_score) VALUES
(1, 1, 8.5, 9.0), -- Huy được 9 điểm môn SQL
(1, 2, 7.0, NULL), -- Môn Backend chưa thi cuối kỳ
(2, 1, 6.5, 7.5),
(3, 4, 9.0, 8.0);

-- 1. Cập nhật email cho Sinh viên (Giả sử Lương Huy đổi email)
UPDATE Student 
SET email = 'huy.dev.2026@student.vn' 
WHERE student_id = 1;

-- 2. Cập nhật mô tả cho một khóa học (Khóa 1)
UPDATE Course 
SET short_description = 'Học SQL chuyên sâu, thực hành dự án thực tế' 
WHERE course_id = 1;

-- 3. Cập nhật điểm cuối kỳ cho sinh viên (Cập nhật môn Backend cho Huy)
UPDATE Result 
SET final_score = 9.5 
WHERE student_id = 1 AND course_id = 2;

-- Xóa lượt đăng ký không hợp lệ của Sinh viên 2 (Môn 3: Frontend)
-- Bước 1: Xóa kết quả học tập trước (Nếu có)
DELETE FROM Result 
WHERE student_id = 2 AND course_id = 3;

-- Bước 2: Xóa lượt đăng ký
DELETE FROM Enrollment 
WHERE student_id = 2 AND course_id = 3;

-- 1. Lấy danh sách tất cả sinh viên
SELECT * FROM Student;

-- 2. Lấy danh sách giảng viên
SELECT * FROM Instructor;

-- 3. Lấy danh sách các khóa học
SELECT * FROM Course;

-- 4. Lấy thông tin các lượt đăng ký khóa học
SELECT * FROM Enrollment;

-- 5. Lấy thông tin các lần đánh giá kết quả
SELECT * FROM Result;