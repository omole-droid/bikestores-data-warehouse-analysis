CREATE TABLE Fact_Sales (
    OrderKey INT,
    CustomerKey INT,
    ProductKey INT,
    StoreKey INT,
    StaffKey INT,
    OrderDateKey INT,
    Quantity INT,
    GrossAmount DECIMAL(10,2),
    DiscountAmount DECIMAL(10,2),
    NetAmount DECIMAL(10,2)

    PRIMARY KEY (OrderKey, ProductKey),

    -- Foreign Keys
    CONSTRAINT FK_Fact_Customer FOREIGN KEY (CustomerKey)
        REFERENCES Dim_Customer(CustomerKey),

    CONSTRAINT FK_Fact_Product FOREIGN KEY (ProductKey)
        REFERENCES Dim_Product(ProductKey),

    CONSTRAINT FK_Fact_Store FOREIGN KEY (StoreKey)
        REFERENCES Dim_Store(StoreKey),

    CONSTRAINT FK_Fact_Staff FOREIGN KEY (StaffKey)
        REFERENCES Dim_Staff(StaffKey),

    CONSTRAINT FK_Fact_Date FOREIGN KEY (OrderDateKey)
        REFERENCES Dim_Date(DateKey)
);