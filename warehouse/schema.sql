-- Data Warehouse Schema cho Quản lý Khách Sạn

CREATE TABLE DimDate (
    DateKey INT PRIMARY KEY,
    Date DATE,
    Year INT,
    Month INT,
    Day INT
);

CREATE TABLE DimCustomer (
    CustomerKey INT PRIMARY KEY,
    CustomerID INT,
    Name NVARCHAR(100),
    Country NVARCHAR(50),
    Age INT
);

CREATE TABLE DimRoom (
    RoomKey INT PRIMARY KEY,
    RoomID INT,
    RoomType NVARCHAR(50),
    Capacity INT
);

CREATE TABLE FactBooking (
    BookingKey INT PRIMARY KEY,
    DateKey INT,
    CustomerKey INT,
    RoomKey INT,
    Revenue DECIMAL(18,2),
    Nights INT,
    FOREIGN KEY (DateKey) REFERENCES DimDate(DateKey),
    FOREIGN KEY (CustomerKey) REFERENCES DimCustomer(CustomerKey),
    FOREIGN KEY (RoomKey) REFERENCES DimRoom(RoomKey)
);
