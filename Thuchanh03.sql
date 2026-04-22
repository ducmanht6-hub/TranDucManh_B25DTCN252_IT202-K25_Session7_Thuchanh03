CREATE TABLE Regions (
    ID INT PRIMARY KEY,
    RegionName VARCHAR(100)
);

CREATE TABLE Stores (
    ID INT PRIMARY KEY,
    StoreName VARCHAR(100),
    RegionId INT,
    FOREIGN KEY (RegionId) REFERENCES Regions(ID)
);

CREATE TABLE Staffs (
    ID INT PRIMARY KEY,
    Name VARCHAR(100),
    StoreId INT,
    FOREIGN KEY (StoreId) REFERENCES Stores(ID)
);

INSERT INTO Regions (ID, RegionName) VALUES
(1, 'Miền Bắc'),
(2, 'Miền Nam');

INSERT INTO Stores (ID, StoreName, RegionId) VALUES
(101, 'CH Hà Nội', 1),
(102, 'CH HCM', 2);

INSERT INTO Staffs (ID, Name, StoreId) VALUES
(1001, 'Nguyen Van A', 101),
(1002, 'Tran Thi B', 101),
(1003, 'Le Van C', 102);

SELECT * FROM Regions;
SELECT * FROM Stores;
SELECT * FROM Staffs;

SELECT r.ID
FROM Regions AS r
WHERE r.RegionName = 'Miền Bắc';

SELECT st.ID
FROM Stores AS st
WHERE st.RegionId IN (
    SELECT r.ID
    FROM Regions AS r
    WHERE r.RegionName = 'Miền Bắc'
);

SELECT s.Name
FROM Staffs AS s
WHERE s.StoreId IN (
    SELECT st.ID
    FROM Stores AS st
    WHERE st.RegionId IN (
        SELECT r.ID
        FROM Regions AS r
        WHERE r.RegionName = 'Miền Bắc'
    )
);