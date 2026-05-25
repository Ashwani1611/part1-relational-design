# Normalization Notes

## 1. Repeated Data I Found

1. raw_student_import has student name, email and batch code.
But this same data is already in students and batches tables.
So same data is saved in two places.

2. regrade_requests has student_id saved again.
But we can already find the student from submission_id.
So this is extra repeated data.

3. submissions has contest_id saved directly.
But we can find this from contest_problems table.
So it is slightly repeated.

## 2. Why Separate Tables Help

1. batches is separate from students.
If it was not separate then batch name and dates would
repeat for every single student row. That is wasteful.

2. test_cases is separate from problems.
If test cases were inside problems table then problem data
would repeat for every test case row. Not good.

## 3. Functional Dependency

1. In students table batch program and dates depend on batch_id.
But batch_id is not the primary key of students.
So we moved batch data to its own batches table.
This removes transitive dependency.

2. In enrollments table final_grade depends on both
student_id and course_id together not just one of them.
So composite key makes sense here.

## 4. Normal Forms Check

1NF - every column has one value only. No multiple values
in one column. All rows are unique. 1NF is ok.

2NF - every column depends on the full primary key.
No column depends on only part of the key. 2NF is ok.

3NF - batch details were depending on batch_id inside students
table which is transitive dependency. We fixed this by making
batches a separate table. 3NF is now ok.

## 5. Trade-offs I Made

1. I kept student_id in regrade_requests even though we can
get it from submission. Reason is it makes queries easier.

2. I kept contest_id in submissions for faster lookup.
Even though it adds small redundancy it helps in joins.

3. raw_student_import is not normalized on purpose.
It is just a temporary staging table for importing data.