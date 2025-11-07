// Connect using Mongo shell before running:
// mongosh
// Then paste this code or run using: load("mongodb_crud.js")

// Use or create database
use collegeDB

// Drop existing collection (optional for clean start)
db.students.drop()

// 1. CREATE (Insert)
db.students.insertMany([
  { name: "Ayush", roll_no: 1, course: "Computer", marks: 87 },
  { name: "Nikhil", roll_no: 2, course: "Electronics", marks: 91 },
  { name: "Nilesh", roll_no: 3, course: "Mechanical", marks: 79 },
  { name: "Rohit", roll_no: 4, course: "Computer", marks: 95 }
])
print("Documents inserted successfully")

// 2. READ (Find)
print("All Students:")
printjson(db.students.find().toArray())

print("Students with marks > 85:")
printjson(db.students.find({ marks: { $gt: 85 } }).toArray())

// 3. UPDATE
db.students.updateOne(
  { roll_no: 3 },
  { $set: { marks: 82 } }
)
print("Updated marks for roll_no 3")

db.students.updateMany(
  { course: "Computer" },
  { $set: { course: "CSE" } }
)
print("Updated course name for all Computer students")

// 4. DELETE
db.students.deleteOne({ roll_no: 4 })
print("Deleted student with roll_no 4")

// Final data check
print("Final Data in Collection:")
printjson(db.students.find().toArray())

// Show all collections
print("Collections in Database:")
printjson(db.getCollectionNames())
