# Assumptions

1. IDs like student_id and batch_id are text based like "STU001" not numbers.
2. contest_id in submissions can be empty because some submissions are just practice.
3. difficulty in problems is only Easy, Medium or Hard based on CSV data.
4. final_grade in enrollments can be empty because some students are still studying.
5. similarity_score in plagiarism_flags is a decimal between 0 and 1 like 0.85.
6. is_active and is_hidden are 0 or 1 values like boolean.
7. One student can submit multiple times for the same problem.
8. operation_requests is for admin use only to manage and fix data.