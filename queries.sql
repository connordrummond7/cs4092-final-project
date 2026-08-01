-- query 1: products that are low in stock
SELECT Name, StockQuantity
FROM Product
WHERE StockQuantity < 25;

-- query 2: multi table query, customer names with what they bought
SELECT C.Name, P.Name, Pu.Quantity, Pu.PurchaseDate
FROM Purchase AS Pu
INNER JOIN Customer AS C ON Pu.CustomerID = C.CustomerID
INNER JOIN Product AS P ON Pu.ProductID = P.ProductID;

-- query 3: total spent per customer
SELECT C.CustomerID, C.Name, SUM(P.Price * Pu.Quantity) AS TotalSpent
FROM Purchase AS Pu
INNER JOIN Customer AS C ON Pu.CustomerID = C.CustomerID
INNER JOIN Product AS P ON Pu.ProductID = P.ProductID
GROUP BY C.CustomerID, C.Name;