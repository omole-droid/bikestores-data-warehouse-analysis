CREATE TABLE Dim_Store (
    StoreKey INT IDENTITY(1,1) PRIMARY KEY,
    StoreID INT,
    StoreName NVARCHAR(255),
    Phone NVARCHAR(50),
    Email NVARCHAR(255),
    Street NVARCHAR(255),
    City NVARCHAR(100),
    State NVARCHAR(50),
    ZipCode NVARCHAR(20)
);