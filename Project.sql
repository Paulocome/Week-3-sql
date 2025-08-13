 -- ==========================================
-- Automatic SQL Exercise: Expense Tracking
-- ==========================================

-- 1. Create the table
CREATE TABLE Expenses (
    ExpenseID INT PRIMARY KEY,
    Category VARCHAR(50),
    Amount DECIMAL(10,2),
    Date DATE
);

-- 2. Automatic insertion of expenses using CTE
WITH InputData AS (
    SELECT 1 AS ExpenseID, 'Food' AS Category, 200.00 AS Amount, CAST('2025-08-01' AS DATE) AS Date
    UNION ALL
    SELECT 2, 'Transport', 50.00, '2025-08-01'
    UNION ALL
    SELECT 3, 'Entertainment', 120.00, '2025-08-02'
    UNION ALL
    SELECT 4, 'Food', 180.00, '2025-08-03'
    UNION ALL
    SELECT 5, 'Transport', 60.00, '2025-08-04'
    UNION ALL
    SELECT 6, 'Education', 300.00, '2025-08-05'
    UNION ALL
    SELECT 7, 'Entertainment', 80.00, '2025-08-06'
)
INSERT INTO Expenses (ExpenseID, Category, Amount, Date)
SELECT ExpenseID, Category, Amount, Date FROM InputData;

-- 3. Queries with grouping and summarization

-- a) Total spent by category
SELECT Category, SUM(Amount) AS TotalSpent
FROM Expenses
GROUP BY Category;

-- b) Average spent by category
SELECT Category, AVG(Amount) AS AvgSpent
FROM Expenses
GROUP BY Category;

-- c) Total spent per day
SELECT Date, SUM(Amount) AS TotalPerDay
FROM Expenses
GROUP BY Date
ORDER BY Date;

-- d) Categories with total spending above 100
SELECT Category, SUM(Amount) AS TotalSpent
FROM Expenses
GROUP BY Category
HAVING SUM(Amount) > 100;

-- 4. Summary:
-- CTE (InputData) -> allows inserting all data at once
-- GROUP BY        -> groups records by category or date
-- SUM()           -> calculates total spending
-- AVG()           -> calculates average spending
-- HAVING          -> filters groups
