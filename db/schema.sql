IF DB_ID(N'MarketplaceDB') IS NOT NULL
BEGIN
    ALTER DATABASE MarketplaceDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE MarketplaceDB;
END
GO

CREATE DATABASE MarketplaceDB;
GO

USE MarketplaceDB;
GO

CREATE TABLE Role
(
    ID   INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE AppUser
(
    ID       INT IDENTITY(1,1) PRIMARY KEY,
    Login    NVARCHAR(50)  NOT NULL UNIQUE,
    PassHash NVARCHAR(200) NOT NULL,
    RoleID   INT NOT NULL REFERENCES Role(ID)
);

CREATE TABLE Category
(
    ID   INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Product
(
    ID            INT IDENTITY(1,1) PRIMARY KEY,
    Name          NVARCHAR(150)  NOT NULL,
    Description   NVARCHAR(1000) NULL,
    Price         DECIMAL(10,2)  NOT NULL CHECK (Price >= 0),
    CategoryID    INT NOT NULL REFERENCES Category(ID),
    ImagePath     NVARCHAR(200)  NULL,
    StockQuantity INT NOT NULL CHECK (StockQuantity >= 0),
    PackQuantity  INT NULL CHECK (PackQuantity > 0),
    IsAvailable   BIT NOT NULL DEFAULT 1
);

CREATE TABLE Review
(
    ID          INT IDENTITY(1,1) PRIMARY KEY,
    ProductID   INT NOT NULL REFERENCES Product(ID),
    UserID      INT NOT NULL REFERENCES AppUser(ID),
    Rating      INT NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    Text        NVARCHAR(1000) NULL,
    CreatedDate DATETIME NOT NULL DEFAULT GETDATE(),
    UNIQUE (ProductID, UserID)
);

CREATE TABLE Favorite
(
    UserID    INT NOT NULL REFERENCES AppUser(ID),
    ProductID INT NOT NULL REFERENCES Product(ID),
    PRIMARY KEY (UserID, ProductID)
);

CREATE TABLE CartItem
(
    UserID    INT NOT NULL REFERENCES AppUser(ID),
    ProductID INT NOT NULL REFERENCES Product(ID),
    Quantity  INT NOT NULL CHECK (Quantity > 0),
    PRIMARY KEY (UserID, ProductID)
);

CREATE TABLE PickupPoint
(
    ID       INT IDENTITY(1,1) PRIMARY KEY,
    Address  NVARCHAR(300) NOT NULL,
    IsActive BIT NOT NULL DEFAULT 1
);

CREATE TABLE DeliveryType
(
    ID   INT PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE OrderStatus
(
    ID   INT PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE [Order]
(
    ID              INT IDENTITY(1,1) PRIMARY KEY,
    UserID          INT NOT NULL REFERENCES AppUser(ID),
    CreatedDate     DATETIME NOT NULL DEFAULT GETDATE(),
    DeliveryTypeID  INT NOT NULL REFERENCES DeliveryType(ID),
    DeliveryAddress NVARCHAR(300) NULL,
    PickupPointID   INT NULL REFERENCES PickupPoint(ID),
    StatusID        INT NOT NULL REFERENCES OrderStatus(ID),
    CHECK ((DeliveryTypeID = 1 AND DeliveryAddress IS NOT NULL AND PickupPointID IS NULL)
        OR (DeliveryTypeID = 2 AND PickupPointID IS NOT NULL AND DeliveryAddress IS NULL))
);

CREATE TABLE OrderItem
(
    OrderID   INT NOT NULL REFERENCES [Order](ID),
    ProductID INT NOT NULL REFERENCES Product(ID),
    Quantity  INT NOT NULL CHECK (Quantity > 0),
    Price     DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (OrderID, ProductID)
);
GO
