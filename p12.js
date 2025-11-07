// Use or create database
use shopDB

// Drop collection if it exists
db.sales.drop()

// Insert sample data
db.sales.insertMany([
  { item: "Pen", quantity: 5, price: 10 },
  { item: "Book", quantity: 2, price: 100 },
  { item: "Pen", quantity: 3, price: 10 },
  { item: "Pencil", quantity: 10, price: 5 },
  { item: "Book", quantity: 1, price: 100 }
])

// Map function - emits (key, value) pairs
var mapFunction = function() {
  var total = this.quantity * this.price
  emit(this.item, total) // key = item name, value = total sale for that document
}

// Reduce function - sums up values for each key
var reduceFunction = function(key, values) {
  return Array.sum(values) // add all total sales for each item
}

// Run MapReduce
db.sales.mapReduce(
  mapFunction,
  reduceFunction,
  { out: "total_sales" } // output goes into a new collection
)

// Display result
print("Total Sales for each item:")
printjson(db.total_sales.find().toArray())
