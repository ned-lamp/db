from pymongo import MongoClient

# Connect to MongoDB (make sure mongod is running)
client = MongoClient("mongodb://localhost:27017/")

# Create or connect to a database
db = client["collegeDB"]

# Create or connect to a collection
students = db["students"]
def add_student(name, roll, marks):
    student = {"name": name, "roll_no": roll, "marks": marks}
    students.insert_one(student)
    print("Student added successfully!")

def view_students():
    print("All Students:")
    for s in students.find():
        print(s)

def update_student(roll, new_marks):
    result = students.update_one({"roll_no": roll}, {"$set": {"marks": new_marks}})
    if result.modified_count > 0:
        print("Student marks updated successfully!")
    else:
        print("No student found with that roll number.")

def delete_student(roll):
    result = students.delete_one({"roll_no": roll})
    if result.deleted_count > 0:
        print("Student deleted successfully!")
    else:
        print("No student found with that roll number.")

# Menu-driven simple navigation
while True:
    print("\n1. Add Student")
    print("2. View Students")
    print("3. Update Student Marks")
    print("4. Delete Student")
    print("5. Exit")

    choice = input("Enter your choice: ")

    if choice == "1":
        name = input("Enter student name: ")
        roll = int(input("Enter roll number: "))
        marks = int(input("Enter marks: "))
        add_student(name, roll, marks)

    elif choice == "2":
        view_students()

    elif choice == "3":
        roll = int(input("Enter roll number to update: "))
        marks = int(input("Enter new marks: "))
        update_student(roll, marks)

    elif choice == "4":
        roll = int(input("Enter roll number to delete: "))
        delete_student(roll)

    elif choice == "5":
        print("Exiting...")
        break

    else:
        print("Invalid choice, try again.")

# pip install pymongo