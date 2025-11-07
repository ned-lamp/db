// Connect in Mongo shell first:
// mongosh
// Then run: load("mongodb_aggregation_indexing.js")

// Use or create a database
use companyDB

// Drop old collection if it exists
db.employee.drop()

// Insert sample employee data
db.employee.insertMany([
    { emp_id: 1, name: "Ayush", dept: "IT", salary: 55000, city: "Nashik", age: 24 },
    { emp_id: 2, name: "Nikhil", dept: "HR", salary: 40000, city: "Pune", age: 26 },
    { emp_id: 3, name: "Nilesh", dept: "Finance", salary: 60000, city: "Mumbai", age: 29 },
    { emp_id: 4, name: "Rohit", dept: "IT", salary: 75000, city: "Nashik", age: 28 },
    { emp_id: 5, name: "Sneha", dept: "Finance", salary: 80000, city: "Pune", age: 32 },
    { emp_id: 6, name: "Priya", dept: "HR", salary: 45000, city: "Mumbai", age: 25 },
    { emp_id: 7, name: "Suresh", dept: "IT", salary: 90000, city: "Pune", age: 35 },
    { emp_id: 8, name: "Manoj", dept: "Finance", salary: 67000, city: "Nashik", age: 31 }
])

// 1. Display all documents
db.employee.find()

// 2. Create an index on dept (improves query performance)
db.employee.createIndex({ dept: 1 })

// 3. Create a compound index (on dept and city)
db.employee.createIndex({ dept: 1, city: 1 })

// 4. Use aggregation to count employees in each department
db.employee.aggregate([
    { $group: { _id: "$dept", total_employees: { $sum: 1 } } }
])

// 5. Find average salary per department
db.employee.aggregate([
    { $group: { _id: "$dept", avg_salary: { $avg: "$salary" } } }
])

// 6. Find the highest salary in each department
db.employee.aggregate([
    { $group: { _id: "$dept", max_salary: { $max: "$salary" } } }
])

// 7. Find the lowest salary in each department
db.employee.aggregate([
    { $group: { _id: "$dept", min_salary: { $min: "$salary" } } }
])

// 8. Sort employees by salary in descending order
db.employee.find().sort({ salary: -1 })

// 9. Display only selected fields (name, dept, salary)
db.employee.find({}, { name: 1, dept: 1, salary: 1, _id: 0 })

// 10. Filter employees with salary greater than 60000
db.employee.find({ salary: { $gt: 60000 } })

// 11. Count number of employees in each city using aggregation
db.employee.aggregate([
    { $group: { _id: "$city", total: { $sum: 1 } } }
])

// 12. Use $match in aggregation to filter first, then group
db.employee.aggregate([
    { $match: { dept: "IT" } },
    { $group: { _id: "$city", avg_salary: { $avg: "$salary" } } }
])

// 13. Use $project to create a new computed field (annual salary)
db.employee.aggregate([
    { $project: { name: 1, dept: 1, annual_salary: { $multiply: ["$salary", 12] } } }
])

// 14. Use $sort in aggregation to sort by department and salary
db.employee.aggregate([
    { $sort: { dept: 1, salary: -1 } }
])

// 15. Use $limit to show top 3 highest paid employees
db.employee.aggregate([
    { $sort: { salary: -1 } },
    { $limit: 3 }
])

// Check indexes created
db.employee.getIndexes()
