"""
CREATE DATABASE company;

USE company;

CREATE TABLE department (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(50)
);

CREATE TABLE employee (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50),
    dept_id INT,
    salary DECIMAL(10,2),
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

INSERT INTO department (dept_name) VALUES ('HR'), ('IT'), ('Finance');
INSERT INTO employee (emp_name, dept_id, salary)
VALUES ('Ayush', 2, 45000), ('Nikhil', 1, 35000), ('Nilesh', 3, 50000);

"""

"""server.py
import mysql.connector

def connect_db():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="yourpassword",   # change this
        database="company"
    )

def view_employees():
    db = connect_db()
    cursor = db.cursor()
    query = '''SELECT e.emp_name, d.dept_name, e.salary 
               FROM employee e 
               JOIN department d ON e.dept_id = d.dept_id'''
    cursor.execute(query)
    for row in cursor.fetchall():
        print(row)
    db.close()

def add_employee(name, dept_id, salary):
    db = connect_db()
    cursor = db.cursor()
    cursor.execute("INSERT INTO employee (emp_name, dept_id, salary) VALUES (%s, %s, %s)",
                   (name, dept_id, salary))
    db.commit()
    print("Employee added successfully.")
    db.close()

def delete_employee(emp_id):
    db = connect_db()
    cursor = db.cursor()
    cursor.execute("DELETE FROM employee WHERE emp_id=%s", (emp_id,))
    db.commit()
    print("Employee deleted successfully.")
    db.close()
"""

"""client.py
import app_server

while True:
    print("\n--- Company DB Menu ---")
    print("1. View Employees")
    print("2. Add Employee")
    print("3. Delete Employee")
    print("4. Exit")

    choice = input("Enter your choice: ")

    if choice == '1':
        app_server.view_employees()

    elif choice == '2':
        name = input("Enter Employee Name: ")
        dept = input("Enter Department ID: ")
        salary = input("Enter Salary: ")
        app_server.add_employee(name, dept, salary)

    elif choice == '3':
        emp_id = input("Enter Employee ID to delete: ")
        app_server.delete_employee(emp_id)

    elif choice == '4':
        print("Exiting...")
        break

    else:
        print("Invalid choice!")
"""