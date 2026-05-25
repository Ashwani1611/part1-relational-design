# Schema Understanding — CodeJudge Database

## 1. students
This table holds all the students.
Each student has a unique ID, roll number and email.
A student belongs to one batch.

## 2. batches
A batch is a group of students studying together.
Like "Batch B1" or "Batch B2".
It has a start date and end date.

## 3. courses
These are the subjects taught on the platform.
Like "Python", "DSA", "Web Dev" etc.
Each course has a code and credit hours.

## 4. enrollments
This tells us which student is enrolled in which course.
One student can enroll in many courses.
One course can have many students.
So this is a joining table between students and courses.

## 5. problems
These are the coding problems students have to solve.
Each problem belongs to a course.
It has a difficulty level like Easy or Medium.
And a max score.

## 6. submissions
When a student submits a solution to a problem, it goes here.
It stores the language used, score, status, and time.
One student can submit multiple times for same problem.

## 7. test_cases
Every problem has test cases to check if solution is correct.
This table stores those test cases.
Some test cases are hidden from students.

## 8. test_results
When a submission is run against test cases, results go here.
It tells if each test case passed or failed.
Also stores runtime and memory used.

## 9. contests
A contest is a timed coding competition.
It belongs to a course and has a start and end time.
Students solve problems during the contest window.

## 10. contest_problems
This table links contests to problems.
One contest can have many problems.
problem_order tells the sequence of problems in contest.

## 11. sessions
A session is one class held for a course.
Like a lecture or lab session.
It has a date and type.

## 12. attendance
This tracks if a student attended a session or not.
attendance_status can be present or absent.

## 13. regrade_requests
If a student thinks their submission was graded wrongly,
they can request a regrade.
This table stores those requests and their status.

## 14. plagiarism_flags
If two submissions look too similar, they get flagged here.
It stores the similarity score between two submissions.

## 15. operation_requests
Admin level requests to change or fix data.
Like correcting a student record or fixing a score.
It needs approval before execution.

## 16. raw_student_import
This is raw data imported from outside.
It is not cleaned or validated yet.
Used as a staging area before adding to students table.