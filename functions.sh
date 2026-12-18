#!/bin/bash

# All functions of the Student Management System are written here.
# Each student record is stored in this format:
# ID|NAME|DEPARTMENT|EMAIL

DATA_FILE="data/students.txt"

# Check whether a student ID already exists
id_exists()
{
    local search_id="$1"

    while IFS='|' read -r id name department email
    do
        if [[ "$id" == "$search_id" ]]; then
            return 0
        fi
    done < "$DATA_FILE"

    return 1
}

# Add a new student
add_student()
{
    echo
    echo "---------- Add Student ----------"

    read -rp "Enter Student ID (numbers only): " id
    if [[ ! "$id" =~ ^[0-9]+$ ]]; then
        echo "Error: Student ID must contain numbers only."
        return
    fi

    if id_exists "$id"; then
        echo "Error: This Student ID already exists."
        return
    fi

    read -rp "Enter Student Name: " name
    if [[ -z "$name" || "$name" == *"|"* ]]; then
        echo "Error: Name cannot be empty or contain | character."
        return
    fi

    read -rp "Enter Department: " department
    if [[ -z "$department" || "$department" == *"|"* ]]; then
        echo "Error: Department cannot be empty or contain | character."
        return
    fi

    read -rp "Enter Email: " email
    if [[ ! "$email" =~ ^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$ || "$email" == *"|"* ]]; then
        echo "Error: Please enter a valid email address."
        return
    fi

    echo "$id|$name|$department|$email" >> "$DATA_FILE"
    echo "Student added successfully!"
}

# Display all student records
view_students()
{
    echo
    echo "---------------- All Students ----------------"

    if [[ ! -s "$DATA_FILE" ]]; then
        echo "No student records found."
        return
    fi

    printf "%-12s %-22s %-18s %-28s\n" "ID" "NAME" "DEPARTMENT" "EMAIL"
    echo "--------------------------------------------------------------------------"

    while IFS='|' read -r id name department email
    do
        printf "%-12s %-22s %-18s %-28s\n" "$id" "$name" "$department" "$email"
    done < "$DATA_FILE"
}

# Search a student by ID
search_student()
{
    echo
    echo "---------- Search Student ----------"
    read -rp "Enter Student ID to search: " search_id

    if [[ ! "$search_id" =~ ^[0-9]+$ ]]; then
        echo "Error: Student ID must contain numbers only."
        return
    fi

    if id_exists "$search_id"; then
        while IFS='|' read -r id name department email
        do
            if [[ "$id" == "$search_id" ]]; then
                echo "Student Found:"
                echo "ID         : $id"
                echo "Name       : $name"
                echo "Department : $department"
                echo "Email      : $email"
                return
            fi
        done < "$DATA_FILE"
    else
        echo "Student not found."
    fi
}

# Update a student's information
update_student()
{
    echo
    echo "---------- Update Student ----------"
    read -rp "Enter Student ID to update: " update_id

    if [[ ! "$update_id" =~ ^[0-9]+$ ]]; then
        echo "Error: Student ID must contain numbers only."
        return
    fi

    if ! id_exists "$update_id"; then
        echo "Student not found."
        return
    fi

    read -rp "Enter new Name: " new_name
    if [[ -z "$new_name" || "$new_name" == *"|"* ]]; then
        echo "Error: Name cannot be empty or contain | character."
        return
    fi

    read -rp "Enter new Department: " new_department
    if [[ -z "$new_department" || "$new_department" == *"|"* ]]; then
        echo "Error: Department cannot be empty or contain | character."
        return
    fi

    read -rp "Enter new Email: " new_email
    if [[ ! "$new_email" =~ ^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$ || "$new_email" == *"|"* ]]; then
        echo "Error: Please enter a valid email address."
        return
    fi

    temp_file=$(mktemp)
    while IFS='|' read -r id name department email
    do
        if [[ "$id" == "$update_id" ]]; then
            echo "$id|$new_name|$new_department|$new_email" >> "$temp_file"
        else
            echo "$id|$name|$department|$email" >> "$temp_file"
        fi
    done < "$DATA_FILE"

    mv "$temp_file" "$DATA_FILE"
    echo "Student information updated successfully!"
}

# Delete a student record
delete_student()
{
    echo
    echo "---------- Delete Student ----------"
    read -rp "Enter Student ID to delete: " delete_id

    if [[ ! "$delete_id" =~ ^[0-9]+$ ]]; then
        echo "Error: Student ID must contain numbers only."
        return
    fi

    if ! id_exists "$delete_id"; then
        echo "Student not found."
        return
    fi

    read -rp "Are you sure you want to delete this record? (y/n): " confirm
    if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
        echo "Delete cancelled."
        return
    fi

    temp_file=$(mktemp)
    while IFS='|' read -r id name department email
    do
        if [[ "$id" != "$delete_id" ]]; then
            echo "$id|$name|$department|$email" >> "$temp_file"
        fi
    done < "$DATA_FILE"

    mv "$temp_file" "$DATA_FILE"
    echo "Student record deleted successfully."
}

# Display a simple summary report
show_report()
{
    echo
    echo "---------- Summary Report ----------"

    total=$(wc -l < "$DATA_FILE")
    echo "Total Students: $total"

    if [[ "$total" -eq 0 ]]; then
        echo "No records available for the report."
        return
    fi

    echo
    echo "Students by Department:"
    cut -d '|' -f 3 "$DATA_FILE" | sort | uniq -c
}
