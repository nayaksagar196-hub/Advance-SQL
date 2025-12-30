/* Q1. What is a Common Table Expression (CTE), and how does it improve SQL query readability?

A CTE is a temporary result set defined using the WITH clause. It improves readability by
breaking complex queries into logical, reusable blocks.
*/

/* Q2. Why are some views updatable while others are read-only?

Views are updatable if they are based on a single table and do not use aggregates,
GROUP BY, DISTINCT, or joins. Otherwise, they are read-only.
*/

/* Q3. Advantages of stored procedures:

- Reusability
- Better performance (precompiled)
- Improved security
- Reduced network traffic
*/

/* Q4. Purpose of triggers:

Triggers automatically execute SQL code in response to INSERT, UPDATE, or DELETE events.
Use case: Automatically archiving deleted records.
*/

/* Q5. Data modelling and normalization:

They reduce data redundancy, improve data integrity, and make databases scalable
and easier to maintain.
*/

-- Q6. CTE to calculate total revenue per product and return revenue > 3000

WITH ProductRevenue AS (
    SELECT 
        p.ProductName, 
        SUM(p.Price * s.Quantity) AS TotalRevenue
    FROM Products p
    JOIN Sales s ON p.ProductID = s.ProductID
    GROUP BY p.ProductName
)
SELECT * FROM ProductRevenue 
WHERE TotalRevenue > 3000;


-- Q7. Create view vw_CategorySummary

CREATE VIEW vw_CategorySummary AS
SELECT 
    Category, 
    COUNT(ProductID) AS TotalProducts, 
    AVG(Price) AS AveragePrice
FROM Products
GROUP BY Category;



-- Q8. Create an updatable view and update price using the view

CREATE VIEW vw_ProductUpdate AS
SELECT ProductID, ProductName, Price
FROM Products;

UPDATE vw_ProductUpdate
SET Price = 1300.00
WHERE ProductID = 1;


-- Q9. Stored procedure to return products by category

DELIMITER //

CREATE PROCEDURE GetProductsByCategory (
    IN catName VARCHAR(50)
)
BEGIN
    SELECT * FROM Products 
    WHERE Category = catName;
END //

DELIMITER ;


-- Q10. AFTER DELETE trigger to archive deleted products

CREATE TABLE ProductArchive (
    ProductID INT,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    DeletedAt DATETIME
);

DELIMITER //

CREATE TRIGGER AfterProductDelete
AFTER DELETE ON Products
FOR EACH ROW
BEGIN
    INSERT INTO ProductArchive (ProductID, ProductName, Category, Price)
    VALUES (OLD.ProductID, OLD.ProductName, OLD.Category, OLD.Price);
END //

DELIMITER ;    
