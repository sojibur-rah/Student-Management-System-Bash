# Test Cases

| Test | Action/Input | Expected Result |
|---|---|---|
| 1 | Add a student with valid ID, name, department, email | Student is saved |
| 2 | Add another student using an existing ID | Duplicate ID error |
| 3 | Enter letters in Student ID | Validation error |
| 4 | Leave student name empty | Validation error |
| 5 | View students when records exist | All records are displayed |
| 6 | Search using an existing ID | Matching student details appear |
| 7 | Search using a non-existing ID | Student not found |
| 8 | Update an existing student | New details are saved |
| 9 | Delete an existing student and confirm `y` | Record is removed |
| 10 | Delete a student and answer `n` | Delete is cancelled |
| 11 | Select menu option `9` | Invalid choice message |
| 12 | Show report | Total count and department summary appear |

Run each test and record the actual result and a screenshot in the final report.
