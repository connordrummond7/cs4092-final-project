
CREATE TABLE Staff (
    StaffID INTEGER PRIMARY KEY,
    Name TEXT NOT NULL,
    Email TEXT UNIQUE NOT NULL,
    Role TEXT
);

CREATE TABLE Customer (
    CustomerID INTEGER PRIMARY KEY,
    Name TEXT NOT NULL,
    Email TEXT UNIQUE NOT NULL,
    Address TEXT
);

CREATE TABLE Product (
    ProductID INTEGER PRIMARY KEY,
    Name TEXT NOT NULL,
    Description TEXT,
    Price REAL NOT NULL,
    StockQuantity INTEGER NOT NULL,
    StaffID INTEGER,
    FOREIGN KEY (StaffID) REFERENCES Staff(StaffID)
);

CREATE TABLE Purchase (
    PurchaseID INTEGER PRIMARY KEY,
    CustomerID INTEGER NOT NULL,
    ProductID INTEGER NOT NULL,
    Quantity INTEGER NOT NULL,
    PurchaseDate TEXT,
    PaymentMethod TEXT,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);


INSERT INTO Staff (StaffID, Name, Email, Role) VALUES
(1, 'Karen Foster', 'karen.foster@store.com', 'Manager'),
(2, 'Tom Reyes', 'tom.reyes@store.com', 'Inventory Clerk');

INSERT INTO Customer (CustomerID, Name, Email, Address) VALUES
(1, 'Alex Chen', 'alex.chen@email.com', '123 Maple St, Cincinnati, OH'),
(2, 'Jordan Blake', 'jordan.blake@email.com', '456 Oak Ave, Cincinnati, OH'),
(3, 'Sam Patel', 'sam.patel@email.com', '789 Pine Rd, Cincinnati, OH');

INSERT INTO Product (ProductID, Name, Description, Price, StockQuantity, StaffID) VALUES
(1, 'Wireless Mouse', 'basic wireless mouse', 19.99, 50, 2),
(2, 'Mechanical Keyboard', 'keyboard with blue switches', 59.99, 30, 2),
(3, 'USB-C Cable', '6ft charging cable', 9.99, 100, 1),
(4, 'Monitor Stand', 'adjustable monitor stand', 24.99, 20, 1);

INSERT INTO Purchase (PurchaseID, CustomerID, ProductID, Quantity, PurchaseDate, PaymentMethod) VALUES
(1, 1, 2, 1, '2026-07-10', 'Credit Card'),
(2, 2, 1, 2, '2026-07-12', 'Debit Card'),
(3, 3, 3, 3, '2026-07-15', 'Credit Card'),
(4, 1, 4, 1, '2026-07-20', 'PayPal');
