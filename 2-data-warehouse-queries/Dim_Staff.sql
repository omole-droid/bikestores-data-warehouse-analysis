CREATE TABLE Dim_Staff (
    StaffKey INT IDENTITY(1,1) PRIMARY KEY,
    StaffID INT,
    FullName NVARCHAR(255),
    Email NVARCHAR(255),
    Active INT
);