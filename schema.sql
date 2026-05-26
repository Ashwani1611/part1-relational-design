
-- batches table first because students depend on it
CREATE TABLE batches (
batch_id VARCHAR(50) PRIMARY KEY,
batch_code VARCHAR(20) UNIQUE NOT NULL,
program VARCHAR(100) NOT NULL,
start_date VARCHAR(20),
end_date VARCHAR(20),
batch_status VARCHAR(20));

-- students depend on batches
CREATE TABLE students (
student_id VARCHAR(50) PRIMARY KEY,
roll_number VARCHAR(20) UNIQUE NOT NULL,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(255) UNIQUE NOT NULL,
batch_id VARCHAR(50) NOT NULL,
admission_date VARCHAR(20),
enrollment_status VARCHAR(20),
graduation_year INTEGER,
FOREIGN KEY (batch_id) REFERENCES batches(batch_id));

-- courses are independent
CREATE TABLE courses (
course_id VARCHAR(50) PRIMARY KEY,
course_code VARCHAR(20) UNIQUE NOT NULL,
course_title VARCHAR(200) NOT NULL,
course_status VARCHAR(20),
credit_hours INTEGER);

-- enrollments connect students and courses
CREATE TABLE enrollments (
enrollment_id VARCHAR(50) PRIMARY KEY,
student_id VARCHAR(50) NOT NULL,
course_id VARCHAR(50) NOT NULL,
enrolled_on VARCHAR(20) NOT NULL,
enrollment_status VARCHAR(20),
final_grade VARCHAR(10),
FOREIGN KEY (student_id) REFERENCES students(student_id),
FOREIGN KEY (course_id) REFERENCES courses(course_id));

-- problems 
CREATE TABLE problems (
problem_id VARCHAR(50) PRIMARY KEY,
course_id VARCHAR(50) NOT NULL,
problem_code VARCHAR(20) UNIQUE NOT NULL,
title VARCHAR(200) NOT NULL,
difficulty VARCHAR(10),
max_score INTEGER,
created_at VARCHAR(30),
is_active INTEGER,
FOREIGN KEY (course_id) REFERENCES courses(course_id));

-- contests 
CREATE TABLE contests (
contest_id VARCHAR(50) PRIMARY KEY,
course_id VARCHAR(50) NOT NULL,
contest_title VARCHAR(200) NOT NULL,
start_time VARCHAR(30),
end_time VARCHAR(30),
contest_status VARCHAR(20),
FOREIGN KEY (course_id) REFERENCES courses(course_id));

-- contest_problems links contests and problems
CREATE TABLE contest_problems (
contest_id VARCHAR(50) NOT NULL,
problem_id VARCHAR(50) NOT NULL,
problem_order INTEGER,
PRIMARY KEY (contest_id, problem_id),
FOREIGN KEY (contest_id) REFERENCES contests(contest_id),
FOREIGN KEY (problem_id) REFERENCES problems(problem_id));

-- submissions by students 
CREATE TABLE submissions (
submission_id VARCHAR(50) PRIMARY KEY,
student_id VARCHAR(50) NOT NULL,
problem_id VARCHAR(50) NOT NULL,
contest_id VARCHAR(50),
language VARCHAR(30),
submitted_at VARCHAR(30),
status VARCHAR(30),
score INTEGER,
runtime_ms INTEGER,
FOREIGN KEY (student_id) REFERENCES students(student_id),
FOREIGN KEY (problem_id) REFERENCES problems(problem_id),
FOREIGN KEY (contest_id) REFERENCES contests(contest_id));

-- test cases for each problem
CREATE TABLE test_cases (
test_case_id VARCHAR(50) PRIMARY KEY,
problem_id VARCHAR(50) NOT NULL,
case_no INTEGER,
input_label VARCHAR(100),
expected_output_label VARCHAR(100),
points INTEGER,
is_hidden INTEGER,
FOREIGN KEY (problem_id) REFERENCES problems(problem_id));

-- test results 
CREATE TABLE test_results (
result_id VARCHAR(50) PRIMARY KEY,
submission_id VARCHAR(50) NOT NULL,
test_case_id VARCHAR(50) NOT NULL,
result_status VARCHAR(20),
runtime_ms INTEGER,
memory_kb INTEGER,
awarded_points INTEGER,
FOREIGN KEY (submission_id) REFERENCES submissions(submission_id),
FOREIGN KEY (test_case_id) REFERENCES test_cases(test_case_id));

-- sessions 
CREATE TABLE sessions (
session_id VARCHAR(50) PRIMARY KEY,
course_id VARCHAR(50) NOT NULL,
session_title VARCHAR(200),
session_date VARCHAR(20),
session_type VARCHAR(20),
FOREIGN KEY (course_id) REFERENCES courses(course_id));

-- attendance for each session
CREATE TABLE attendance (
attendance_id VARCHAR(50) PRIMARY KEY,
session_id VARCHAR(50) NOT NULL,
student_id VARCHAR(50) NOT NULL,
attendance_status VARCHAR(20),
marked_at VARCHAR(30),
FOREIGN KEY (session_id) REFERENCES sessions(session_id),
FOREIGN KEY (student_id) REFERENCES students(student_id));

-- regrade requests 
CREATE TABLE regrade_requests (
request_id VARCHAR(50) PRIMARY KEY,
submission_id VARCHAR(50) NOT NULL,
student_id VARCHAR(50) NOT NULL,
requested_at VARCHAR(30),
reason VARCHAR(500),
request_status VARCHAR(20),
resolved_at VARCHAR(30),
FOREIGN KEY (submission_id) REFERENCES submissions(submission_id),
FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- plagiarism flags between two submissions
CREATE TABLE plagiarism_flags (
flag_id VARCHAR(50) PRIMARY KEY,
submission_id VARCHAR(50) NOT NULL,
matched_submission_id VARCHAR(50) NOT NULL,
similarity_score REAL,
flag_status VARCHAR(20),
created_at VARCHAR(30),
FOREIGN KEY (submission_id) REFERENCES submissions(submission_id),
FOREIGN KEY (matched_submission_id) REFERENCES submissions(submission_id)
);

-- operation requests
CREATE TABLE operation_requests (
operation_id VARCHAR(50) PRIMARY KEY,
requested_by VARCHAR(50),
operation_type VARCHAR(50),
target_table VARCHAR(50),
target_record_id VARCHAR(50),
requested_at VARCHAR(30),
reason VARCHAR(500),
approval_status VARCHAR(20),
executed_at VARCHAR(30)
);

--raw import table
CREATE TABLE raw_student_import (
raw_row_id VARCHAR(50) PRIMARY KEY,
roll_number VARCHAR(20),
full_name VARCHAR(100),
email VARCHAR(255),
batch_code VARCHAR(20),
admission_date VARCHAR(20),
import_status VARCHAR(20),
import_notes VARCHAR(500));