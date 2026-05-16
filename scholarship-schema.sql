-- scholarship-schema.sql
-- โครงสร้างฐานข้อมูลสำหรับระบบทุนการศึกษา

CREATE TABLE students (
    student_id   CHAR(8)      NOT NULL PRIMARY KEY,  -- รหัสนิสิต 8 หลัก
    prefix       VARCHAR(10),                         -- คำนำหน้า (นาย, นางสาว ฯลฯ)
    first_name   VARCHAR(100) NOT NULL,
    last_name    VARCHAR(100) NOT NULL,
    faculty_id   INT          NOT NULL,
    created_at   TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE faculties (
    faculty_id   INT          AUTO_INCREMENT PRIMARY KEY,
    faculty_name VARCHAR(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE scholarships (
    id               INT          AUTO_INCREMENT PRIMARY KEY,
    scholarship_name VARCHAR(300) NOT NULL,
    academic_year    CHAR(4)      NOT NULL   -- เช่น '2567'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE scholarship_recipients (
    id             INT       AUTO_INCREMENT PRIMARY KEY,
    student_id     CHAR(8)   NOT NULL,
    scholarship_id INT       NOT NULL,
    academic_year  CHAR(4)   NOT NULL,
    study_year     VARCHAR(30),              -- เช่น 'ชั้นปีที่ 3'
    status         ENUM('approved','rejected','pending') DEFAULT 'approved',
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (student_id)     REFERENCES students(student_id),
    FOREIGN KEY (scholarship_id) REFERENCES scholarships(id),
    INDEX idx_search (student_id, academic_year, status)  -- เพิ่มประสิทธิภาพ Query
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ตัวอย่างข้อมูล (ห้ามใส่ข้อมูลจริงในไฟล์นี้)
INSERT INTO faculties (faculty_name) VALUES
    ('คณะวิศวกรรมศาสตร์'),
    ('คณะแพทยศาสตร์'),
    ('คณะบริหารธุรกิจ');

INSERT INTO scholarships (scholarship_name, academic_year) VALUES
    ('ทุนเรียนดีเด่น ประเภท ก', '2567'),
    ('ทุนส่งเสริมความสามารถพิเศษ', '2567'),
    ('ทุนขาดแคลนทุนทรัพย์ ประเภท ข', '2567');
