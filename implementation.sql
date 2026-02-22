USE cars;
GO

--
SELECT CarID,Make, Model, Year, Price AS DailyRate
FROM Cars
WHERE Status = 'Sold' AND Type = 'Sale';
GO

--
SELECT r.RentalID, c.FirstName + ' ' + c.LastName AS ClientName,
       e.FirstName + ' ' + e.LastName AS EmployeeName,
       r.RentalStartDate, r.RentalEndDate, r.TotalCost
FROM Rentals r
JOIN Clients c ON r.ClientID = c.ClientID
JOIN Employees e ON r.EmployeeID = e.EmployeeID;
GO

--
SELECT SUM(SalePrice) AS TotalSalesRevenue
FROM Sales
WHERE Status = 'Completed';
GO

--
SELECT e.FirstName, e.LastName, MAX(sp.PaymentDate) AS LastPaymentDate
FROM Employees e
LEFT JOIN SalaryPayments sp ON e.EmployeeID = sp.EmployeeID
GROUP BY e.EmployeeID, e.FirstName, e.LastName;
GO

--
SELECT Name, StockQuantity
FROM Accessories
WHERE StockQuantity < 20;
GO

--
SELECT EmployeeID, AVG(Rating) AS AverageRating, COUNT(*) AS NumberOfEvaluations
FROM CustomerEvaluations
GROUP BY EmployeeID;
GO

--
SELECT Make, Model, Year, VIN
FROM Cars
WHERE Status = 'InMaintenance';
GO

--
SELECT Name
FROM Accessories
WHERE StockQuantity = 10;
GO

-- 
SELECT CarID, Make, Model, Year, Price AS DailyRate
FROM Cars
WHERE Status = 'Available' AND Type = 'Rent';
GO
--or
SELECT* FROM AvailableRentalCars

--
SELECT* FROM ActiveEmployees

--
SELECT* FROM CarsInMaintenance

--
EXEC GetSalesByEmployee 1

--
EXEC GetRentalsOfClient 2

--
SELECT Name, StockQuantity
FROM Accessories
WHERE Name = 'Car Cover';