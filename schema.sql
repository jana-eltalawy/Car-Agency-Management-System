CREATE DATABASE cars;
GO
USE cars;
GO

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    HireDate DATE NOT NULL,
    JobTitle VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    IsActive BIT NOT NULL DEFAULT 1
);
GO

CREATE TABLE Clients (
    ClientID INT PRIMARY KEY IDENTITY(1,1),
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    Address VARCHAR(200),
    RegistrationDate DATE NOT NULL
);
GO

CREATE TABLE Cars (
    CarID INT PRIMARY KEY IDENTITY(1,1),
    Make VARCHAR(50) NOT NULL,
    Model VARCHAR(50) NOT NULL,
    Year INT NOT NULL,
    VIN VARCHAR(17) UNIQUE NOT NULL,
    Status VARCHAR(20) NOT NULL CHECK (Status IN ('Available', 'Rented', 'Sold', 'InMaintenance')),
    Type VARCHAR(10) NOT NULL CHECK (Type IN ('Rent', 'Sale')),
    Price DECIMAL(10,2) NOT NULL,
    Mileage INT NOT NULL
);
GO

CREATE TABLE Rentals (
    RentalID INT PRIMARY KEY IDENTITY(1,1),
    CarID INT NOT NULL,
    ClientID INT NOT NULL,
    EmployeeID INT NOT NULL,
    RentalStartDate DATE NOT NULL,
    RentalEndDate DATE,
    TotalCost DECIMAL(10,2),
    FOREIGN KEY (CarID) REFERENCES Cars(CarID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (ClientID) REFERENCES Clients(ClientID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID) ON DELETE CASCADE ON UPDATE CASCADE
);
GO

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY IDENTITY(1,1),
    CarID INT NOT NULL,
    ClientID INT NOT NULL,
    EmployeeID INT NOT NULL,
    SaleDate DATE NOT NULL,
    SalePrice DECIMAL(10,2) NOT NULL,
    Status VARCHAR(20) NOT NULL CHECK (Status IN ('Pending', 'Completed', 'Cancelled')),
    FOREIGN KEY (CarID) REFERENCES Cars(CarID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (ClientID) REFERENCES Clients(ClientID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID) ON DELETE CASCADE ON UPDATE CASCADE
);
GO

CREATE TABLE Maintenance (
    MaintenanceID INT PRIMARY KEY IDENTITY(1,1),
    CarID INT NOT NULL,
    EmployeeID INT NOT NULL,
    MaintenanceDate DATE NOT NULL,
    Description VARCHAR(500),
    Cost DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (CarID) REFERENCES Cars(CarID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID) ON DELETE CASCADE ON UPDATE CASCADE
);
GO

CREATE TABLE Accessories (
    AccessoryID INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(100) NOT NULL,
    Description VARCHAR(500),
    Price DECIMAL(10,2) NOT NULL,
    StockQuantity INT NOT NULL
);
GO

CREATE TABLE AccessorySales (
    AccessorySaleID INT PRIMARY KEY IDENTITY(1,1),
    AccessoryID INT NOT NULL,
    ClientID INT NOT NULL,
    EmployeeID INT NOT NULL,
    SaleDate DATE NOT NULL,
    Quantity INT NOT NULL,
    TotalPrice DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (AccessoryID) REFERENCES Accessories(AccessoryID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (ClientID) REFERENCES Clients(ClientID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID) ON DELETE CASCADE ON UPDATE CASCADE
);
GO

-- Customer Evaluations Table
CREATE TABLE CustomerEvaluations (
    EvaluationID INT PRIMARY KEY IDENTITY(1,1),
    ClientID INT NOT NULL,
    EmployeeID INT NOT NULL,
    Rating INT NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    Comments VARCHAR(500),
    EvaluationDate DATE NOT NULL,
    FOREIGN KEY (ClientID) REFERENCES Clients(ClientID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID) ON DELETE CASCADE ON UPDATE CASCADE
);
GO

CREATE TABLE SalaryPayments (
    PaymentID INT PRIMARY KEY IDENTITY(1,1),
    EmployeeID INT NOT NULL,
    PaymentDate DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentMethod VARCHAR(50) NOT NULL CHECK (PaymentMethod IN ('BankTransfer', 'Check', 'Cash')),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID) ON DELETE CASCADE ON UPDATE CASCADE
);
GO

-- Views
CREATE VIEW AvailableRentalCars AS
SELECT CarID, Make, Model, Year, Price AS DailyRate
FROM Cars
WHERE Status = 'Available' AND Type = 'Rent';
GO

CREATE VIEW ActiveEmployees AS
SELECT EmployeeID, FirstName, LastName, JobTitle
FROM Employees
WHERE IsActive = 1;
GO

CREATE VIEW CarsInMaintenance AS
SELECT CarID, Make, Model, Year
FROM Cars
WHERE Status = 'InMaintenance';
GO

--stored procedures
CREATE PROCEDURE GetSalesByEmployee
    @EmpID INT
AS
BEGIN
    SELECT SaleID, CarID, ClientID, SaleDate, SalePrice, Status
    FROM Sales
    WHERE EmployeeID = @EmpID;
END;
GO

CREATE PROCEDURE GetRentalsOfClient
    @ClientID INT
AS
BEGIN
    SELECT * FROM Rentals
    WHERE ClientID = @ClientID;
END;
GO

--TRIGGERS
CREATE TRIGGER trg_UpdateCarStatusAfterRental
ON Rentals
AFTER INSERT
AS
BEGIN
    UPDATE Cars
    SET Status = 'Rented'
    WHERE CarID IN (SELECT CarID FROM inserted);
END;
GO

--
CREATE TRIGGER trg_UpdateSalesStatusAfterComplete
ON Sales
AFTER INSERT
AS
BEGIN
    UPDATE Cars
    SET Status = 'Sold'
    WHERE CarID IN (SELECT CarID FROM inserted);
END;
GO

--
BEGIN TRANSACTION;
UPDATE Accessories
SET StockQuantity = StockQuantity - 1
WHERE Name = 'Car Cover';
DECLARE @qty INT;
SELECT @qty = StockQuantity FROM Accessories WHERE Name = 'Car Cover';
IF @qty >= 0
    COMMIT;
ELSE
BEGIN
    ROLLBACK;
    PRINT 'Rollback: Stock cannot be negative.';
END;