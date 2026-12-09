CREATE TABLE Dim_Product (
    ProductKey INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    ProductName NVARCHAR(255),
    BrandName NVARCHAR(100),
    CategoryName NVARCHAR(100),
    ModelYear INT,
    ListPrice DECIMAL(10,2)
);

