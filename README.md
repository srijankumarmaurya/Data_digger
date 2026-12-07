# Data Digger – SQL E-Commerce Database

## 📌 Project Description

Data Digger is a simple MySQL project that works like the database of a small online store. It keeps track of:

- **Customers** who shop in the store
- **Orders** that customers place
- **Products** that are for sale
- **Order details**, which are the items inside each order

The SQL file creates the tables, adds sample data, and runs example queries. It is a good way to practise basic SQL and to answer simple questions like "How much money did the store make?" or "Which products sell the most?"

## ✨ Features

| Feature | What it does | SQL used |
| --- | --- | --- |
| Four linked tables | Connects customers, orders, products and order items | CREATE TABLE, PRIMARY KEY, FOREIGN KEY |
| Data safety rules | No empty values, no duplicate emails, IDs numbered automatically | NOT NULL, UNIQUE, AUTO_INCREMENT |
| Add data | Adds sample customers, products, orders and order items | INSERT INTO |
| Read data | Shows all rows, or only the rows you need | SELECT, WHERE |
| Update data | Changes an address, an order total or a price | UPDATE |
| Delete data | Removes a customer, an order or an out-of-stock product | DELETE, ON DELETE CASCADE |
| Range search | Finds products priced between Rs.500 and Rs.2000 | BETWEEN |
| Sorting | Lists products from highest to lowest price | ORDER BY, LIMIT |
| Summary numbers | Highest, lowest and average order, total revenue, times a product sold | MAX(), MIN(), AVG(), SUM(), COUNT() |
| Grouping and joining | Counts units sold per product and shows product names | GROUP BY, JOIN |
| Date filter | Finds orders from the last 30 days | CURDATE(), DATE_SUB() |

## 🛠 Technologies Used

| Technology | Purpose |
| --- | --- |
| MySQL 8.0 or later | Database that stores the data |
| SQL | Language used to build tables and run queries |
| MySQL Workbench / Command Line Client | Running and testing the script |
| Visual Studio Code | Writing the SQL file |
| Git and GitHub | Saving and sharing the project |

## 🗄 Database Design

| Table | What it stores | Columns |
| --- | --- | --- |
| Customers | People who buy from the store | CustomerID (primary key), Name, Email (unique), Address |
| Orders | Each purchase made by a customer | OrderID (primary key), CustomerID (foreign key), OrderDate, TotalAmount |
| Products | Items for sale and how many are left | ProductID (primary key), ProductName, Price, Stock |
| OrderDetails | Items inside each order | OrderDetailID (primary key), OrderID (foreign key), ProductID (foreign key), Quantity, SubTotal |

### How the tables connect

Customers ──< Orders ──< OrderDetails >── Products

- One customer can place many orders.
- One order can have many items.
- One product can appear in many orders.

## 🔍 Sample Queries

**Orders placed in the last 30 days**

SELECT * FROM Orders
WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);

**Total money earned by the store**

SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

**Top 3 best-selling products**

SELECT p.ProductName, SUM(od.Quantity) AS UnitsSold
FROM OrderDetails od
JOIN Products p ON p.ProductID = od.ProductID
GROUP BY p.ProductName
ORDER BY UnitsSold DESC
LIMIT 3;

**Products priced between Rs.500 and Rs.2000**

SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

## 🚀 How to Run / Installation

### What you need

- MySQL Server 8.0 or later
- MySQL Workbench (easiest) or the MySQL Command Line Client

### Steps

1. Download or clone this repository:

   ```
   git clone https://github.com/<your-username>/<your-repo-name>.git
   ```

2. **With MySQL Workbench:** open your connection, go to **File → Open SQL Script**, choose main.sql, and click the lightning bolt icon.

3. **With the command line:** open Command Prompt in the project folder and run:

   ```
   mysql -u root -p < main.sql
   ```

4. Check that it worked:

   ```sql
   USE data_digger;
   SHOW TABLES;
   SELECT * FROM Customers;
   ```

> **Note:** The script deletes and recreates the data_digger database each time, so you can run it again safely. It will erase any older database with the same name.

## 📁 Project Structure

Data-Digger-SQL/
├── main.sql        
├── README.md        
└── output.txt

## 🖼 Output / Screenshots

**Tables created**

![Program Output](output.txt)

## 🎯 What I Learned

- How to design tables and connect them with primary and foreign keys
- How to add, read, update and delete data
- How to use WHERE, BETWEEN, ORDER BY and LIMIT to find the right rows
- How to use SUM(), AVG(), MAX(), MIN() and COUNT() to get totals
- How to use JOIN and GROUP BY to combine tables
- How to answer simple business questions using SQL

## 👩‍💻 Author

**[SRIJAN KUMAR MAURYA]**