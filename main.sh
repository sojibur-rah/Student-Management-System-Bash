#!/bin/bash

# Student Management System - Main File
# Run: bash main.sh

DATA_FILE="data/students.txt"
source "functions.sh"

# Create data folder and data file if they do not exist
mkdir -p data
touch "$DATA_FILE"

while true
do
    clear
    echo "===================================="
    echo "       STUDENT MANAGEMENT SYSTEM"
    echo "===================================="
    echo "1. Add Student"
    echo "2. View All Students"
    echo "3. Search Student"
    echo "4. Update Student"
    echo "5. Delete Student"
    echo "6. Show Summary Report"
    echo "7. Exit"
    echo "------------------------------------"

    read -rp "Enter your choice: " choice

    case "$choice" in
        1) add_student ;;
        2) view_students ;;
        3) search_student ;;
        4) update_student ;;
        5) delete_student ;;
        6) show_report ;;
        7)
            echo "Thank you for using the system."
            exit 0
            ;;
        *)
            echo "Invalid choice! Please enter a number from 1 to 7."
            ;;
    esac

    echo
    read -rp "Press Enter to continue..."
done
