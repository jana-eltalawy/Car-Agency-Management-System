USE cars;
GO

-- Employees
INSERT INTO Employees (FirstName, LastName, Email, Phone, HireDate, JobTitle, Salary)
VALUES
('John', 'Doe', 'john.doe@example.com', '555-1234', '2020-01-15', 'Sales Manager', 60000),
('Jane', 'Smith', 'jane.smith@example.com', '555-5678', '2019-03-22', 'Mechanic', 45000),
('Mike', 'Brown', 'mike.brown@example.com', '555-8765', '2021-06-01', 'Rental Agent', 40000);
GO

-- Clients
INSERT INTO Clients (FirstName, LastName, Email, Phone, Address, RegistrationDate)
VALUES
('Alice', 'Johnson', 'alice.j@example.com', '555-4321', '123 Maple St', '2023-01-10'),
('Bob', 'Williams', 'bob.w@example.com', '555-9876', '456 Oak Ave', '2023-02-15');
GO

-- Cars
INSERT INTO Cars (Make, Model, Year, VIN, Status, Type, Price, Mileage)
VALUES
('Toyota', 'Camry', 2020, 'JTNB11HK7K3000001', 'Available', 'Rent', 50, 15000),
('Honda', 'Civic', 2019, '2HGFC2F69KH000002', 'Available', 'Sale', 15000, 30000),
('Ford', 'Focus', 2018, '1FADP3F28JL000003', 'InMaintenance', 'Rent', 45, 40000),
('Nissan', 'Altima', 2021, '1N4AL3AP9MN000004', 'Sold', 'Sale', 18000, 10000); -- Added sold car
GO

-- Rentals
INSERT INTO Rentals (CarID, ClientID, EmployeeID, RentalStartDate, RentalEndDate, TotalCost)
VALUES
(1, 1, 3, '2023-05-01', '2023-05-07', 350.00),
(1,2,2, '2025-01-02', '2025-06-26', 1000.00)
GO

-- Sales
INSERT INTO Sales (CarID, ClientID, EmployeeID, SaleDate, SalePrice, Status)
VALUES
(2, 2, 1, '2023-04-20', 14500.00, 'Completed');
GO

-- Maintenance
INSERT INTO Maintenance (CarID, EmployeeID, MaintenanceDate, Description, Cost)
VALUES
(3, 2, '2023-04-10', 'Brake pad replacement', 200.00);
GO

-- Accessories
INSERT INTO Accessories (Name, Description, Price, StockQuantity)
VALUES
('Car Cover', 'Protective cover for cars', 75.00, 0);
('GPS Navigator', 'Portable GPS device', 120.00, 10);
GO

-- Accessory Sales
INSERT INTO AccessorySales (AccessoryID, ClientID, EmployeeID, SaleDate, Quantity, TotalPrice)
VALUES
(1, 1, 1, '2023-05-05', 1, 75.00);
GO

-- Customer Evaluations
INSERT INTO CustomerEvaluations (ClientID, EmployeeID, Rating, Comments, EvaluationDate)
VALUES
(1, 3, 5, 'Excellent service and clean cars.', '2023-05-08');
GO

-- Salary Payments
INSERT INTO SalaryPayments (EmployeeID, PaymentDate, Amount, PaymentMethod)
VALUES
(1, '2023-05-01', 5000.00, 'BankTransfer'),
(2, '2023-05-01', 3750.00, 'Check');
GO