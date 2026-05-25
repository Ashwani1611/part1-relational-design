# Keys and Relationships

## students
Primary Key: student_id
Candidate Keys: roll_number, email
Alternate Key: roll_number
Foreign Key: batch_id comes from batches table
email and roll_number should be unique
student_id, email, roll_number cannot be empty

## batches
Primary Key: batch_id
Candidate Key: batch_code
Alternate Key: batch_code
batch_code should be unique
batch_id and batch_code cannot be empty

## courses
Primary Key: course_id
Candidate Key: course_code
Alternate Key: course_code
course_code should be unique
course_id and course_title cannot be empty

## enrollments
Primary Key: enrollment_id
Foreign Keys: student_id from students, course_id from courses
Same student should not enroll in same course twice
student_id, course_id, enrolled_on cannot be empty

## problems
Primary Key: problem_id
Candidate Key: problem_code
Foreign Key: course_id from courses
difficulty should only be Easy, Medium or Hard
max_score should be greater than 0

## submissions
Primary Key: submission_id
Foreign Keys: student_id from students, problem_id from problems, contest_id from contests
score should not be negative
status should be Accepted, Wrong Answer, TLE or Runtime Error

## test_cases
Primary Key: test_case_id
Foreign Key: problem_id from problems
points should not be negative
is_hidden should be 0 or 1 only

## test_results
Primary Key: result_id
Foreign Keys: submission_id from submissions, test_case_id from test_cases
same submission should not have duplicate test case result
awarded_points should not be negative

## contests
Primary Key: contest_id
Foreign Key: course_id from courses
end_time should always be after start_time

## contest_problems
Primary Key: combination of contest_id and problem_id
Foreign Keys: contest_id from contests, problem_id from problems
same problem should not appear twice in same contest

## sessions
Primary Key: session_id
Foreign Key: course_id from courses
session_type should be Lecture, Lab or Contest only

## attendance
Primary Key: attendance_id
Foreign Keys: session_id from sessions, student_id from students
same student should not have two records for same session
attendance_status should be Present, Absent or Late

## regrade_requests
Primary Key: request_id
Foreign Keys: submission_id from submissions, student_id from students
request_status should be Pending, Approved or Rejected

## plagiarism_flags
Primary Key: flag_id
Foreign Keys: submission_id and matched_submission_id both from submissions
similarity_score should be between 0 and 1

## operation_requests
Primary Key: operation_id
approval_status should be Pending, Approved or Rejected
operation_id and operation_type cannot be empty

## raw_student_import
Primary Key: raw_row_id
This is a staging table so constraints are relaxed
roll_number and email should not be empty