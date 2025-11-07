# pip install mysql-connector-python

import mysql.connector

# connect to MySQL database
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="clear",  # replace with your password
    database="test"
)

cursor = conn.cursor()

def add_student():
    roll = int(input("Enter Roll No: "))
    name = input("Enter Name: ")
    marks = int(input("Enter Marks: "))
    query = "INSERT INTO students (roll_no, name, marks) VALUES (%s, %s, %s)"
    cursor.execute(query, (roll, name, marks))
    conn.commit()
    print("Record added successfully!")

def view_students():
    cursor.execute("SELECT * FROM students")
    for row in cursor.fetchall():
        print(row)

def edit_student():
    roll = int(input("Enter Roll No to Update: "))
    new_marks = int(input("Enter New Marks: "))
    query = "UPDATE students SET marks = %s WHERE roll_no = %s"
    cursor.execute(query, (new_marks, roll))
    conn.commit()
    print("Record updated successfully!")

def delete_student():
    roll = int(input("Enter Roll No to Delete: "))
    query = "DELETE FROM students WHERE roll_no = %s"
    cursor.execute(query, (roll,))
    conn.commit()
    print("Record deleted successfully!")

# simple menu for user
while True:
    print("\n--- Student Database Menu ---")
    print("1. Add Student")
    print("2. View Students")
    print("3. Edit Student")
    print("4. Delete Student")
    print("5. Exit")

    choice = input("Enter your choice: ")

    if choice == '1':
        add_student()
    elif choice == '2':
        view_students()
    elif choice == '3':
        edit_student()
    elif choice == '4':
        delete_student()
    elif choice == '5':
        break
    else:
        print("Invalid choice! Try again.")

# close connection
cursor.close()
conn.close()


"""
mysql -u root -p
sudo systemctl stop mysql
sudo mysqld_safe --skip-grant-tables &
mysql -u root
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED BY 'your_new_password';
GRANT ALL PRIVILEGES ON *.* TO 'root'@'localhost' WITH GRANT OPTION;
FLUSH PRIVILEGES;
"""