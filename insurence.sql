CREATE DATABASE IF NOT EXISTS navbase;
USE navbase;

CREATE TABLE Driver (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(100),
    driver_license VARCHAR(20)
);

CREATE TABLE Vehicle (
    vehicle_id INT PRIMARY KEY,
    vehicle_number VARCHAR(20),
    driver_id INT,
    FOREIGN KEY (driver_id) REFERENCES Driver(driver_id)
);

CREATE TABLE Accident (
    accident_id INT PRIMARY KEY,
    accident_date DATE,
    location VARCHAR(100),
    vehicle_id INT,
    damage_amount DECIMAL(10, 2),
    FOREIGN KEY (vehicle_id) REFERENCES Vehicle(vehicle_id)
);

-- Fixed spelling of table name: participatied → participated
CREATE TABLE participated (
    accident_id INT,
    vehicle_id INT,
    driver_id INT,
    damage_amount DECIMAL(10, 2),
    PRIMARY KEY (accident_id, vehicle_id),
    FOREIGN KEY (accident_id) REFERENCES Accident(accident_id),
    FOREIGN KEY (vehicle_id) REFERENCES Vehicle(vehicle_id),
    FOREIGN KEY (driver_id) REFERENCES Driver(driver_id)
);

-- Insert 5 tuples into each table

INSERT INTO Driver VALUES
(1, 'John Doe', 'DL12345'),
(2, 'Jane Smith', 'DL54321'),
(3, 'Mike Johnson', 'DL67890'),
(4, 'Alice Brown', 'DL98765'),
(5, 'Bob White', 'DL11223');

INSERT INTO Vehicle VALUES
(101, 'MH12AB1234', 1),
(102, 'MH13CD5678', 2),
(103, 'MH14EF9101', 3),
(104, 'MH15GH1121', 4),
(105, 'MH16IJ3141', 5);

INSERT INTO Accident VALUES
(1001, '2024-01-10', 'Mumbai', 101, 15000),
(1002, '2024-02-15', 'Pune', 102, 30000),
(1003, '2024-03-20', 'Nagpur', 103, 25000),
(1004, '2024-04-25', 'Nashik', 104, 10000),
(1005, '2024-05-30', 'Aurangabad', 105, 40000);

-- Now populate the participated table — since it's not auto-populated, insert matching data

INSERT INTO participated (accident_id, vehicle_id, driver_id, damage_amount) VALUES
(1001, 101, 1, 15000),
(1002, 102, 2, 30000),
(1003, 103, 3, 25000),
(1004, 104, 4, 10000),
(1005, 105, 5, 40000);

-- Final Query to list the entire participated relation in descending order of damage_amount


SELECT * FROM participated
ORDER BY damage_amount DESC