# Student Management System (Bash)

A beginner-friendly, menu-driven Student Management System developed for the CSE 210: Operating Systems Lab project.

## Features
1. Add a student
2. View all students
3. Search student by ID
4. Update student information
5. Delete a student record (with confirmation)
6. Show total students and department-wise summary
7. Validate student ID, name, department, and email

## Requirements
- Linux operating system, Ubuntu, or WSL on Windows
- Bash shell
- Standard Linux utilities: `cut`, `sort`, `uniq`, `wc`, and `mktemp`

No database installation is required. Student data is stored in `data/students.txt`.

## How to Run
Open a terminal and go to the project directory:

```bash
cd Student_Management_System_Bash
chmod +x main.sh
./main.sh
```

You can also run it with:

```bash
bash main.sh
```

## Project Structure

```text
Student_Management_System_Bash/
├── main.sh
├── functions.sh
├── README.md
├── PROJECT_PROPOSAL.md
├── TEST_CASES.md
└── data/
    └── students.txt
```

## Data Format
Each record is stored on one line:

```text
StudentID|Name|Department|Email
```

Example:

```text
101|Rahim Ahmed|CSE|rahim@example.com
```

Do not manually add the `|` character inside a field because it separates the columns.

## Bash Concepts Used
- Variables: `DATA_FILE`, `choice`, `id`, etc.
- Conditional statements: `if`, `else`, `case`
- Loops: `while`
- Functions: `add_student`, `view_students`, `search_student`, etc.
- Input: `read`
- File handling: `touch`, `echo`, input redirection, append redirection
- Command-line utilities: `cut`, `sort`, `uniq`, `wc`, `mktemp`
- Validation: regular expressions and empty-input checks

## Team Work
Divide the work among 3–4 members and record only the tasks each person actually completes in the final report.

## Important
This is a lab/educational project. It stores records in a plain text file and is not designed for sensitive or production student data.
