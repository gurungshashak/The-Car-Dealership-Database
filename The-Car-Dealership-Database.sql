CREATE DATABASE cars;
USE cars;

CREATE table dealerships(
	dealership_id int auto_increment primary key,
	Username varchar(50),
	address varchar(50),
	phone varchar(12));
    
INSERT INTO dealerships (dealership_id, Username, address, phone) VALUES
(1, 'skywalker92', '128 Maple Crescent, Brookfield, NY 12045', '555-218-4470'),
(2, 'luna_coder', '77 Harbor View Road, Seaside, CA 93950', '555-903-1128'),
(3, 'orbitx_tech', '450 Hilltop Lane, Ridgeville, CO 80401', '555-742-6693');


 CREATE TABLE vehicles (
    VIN VARCHAR(17) PRIMARY KEY,       
    Make VARCHAR(50) NOT NULL,         
    Model VARCHAR(50) NOT NULL,        
    Year INT NOT NULL,                 
    Color VARCHAR(30),                 
    Mileage INT,                       
    Price DECIMAL(10,2),               
    SOLD BOOLEAN DEFAULT FALSE         
);
INSERT INTO vehicles (VIN, Make, Model, Year, Color, Mileage, Price, SOLD) VALUES
('1HGCM82633A004352', 'Honda', 'Accord', 2020, 'Blue', 35000, 18999.99, FALSE),
('1FAFP404X1F192837', 'Ford', 'Mustang', 2019, 'Red', 22000, 25999.99, TRUE),
('2T1BURHE5JC123456', 'Toyota', 'Corolla', 2021, 'White', 15000, 17999.99, FALSE),
('3VWFE21C04M765432', 'Volkswagen', 'Jetta', 2018, 'Black', 42000, 13999.99, FALSE),
('5NPE24AF4FH876543', 'Hyundai', 'Sonata', 2022, 'Silver', 8000, 20999.99, FALSE),
('1C4RJFBG8JC987654', 'Jeep', 'Grand Cherokee', 2020, 'Green', 30000, 32999.99, TRUE),
('1G1BE5SM5J7123456', 'Chevrolet', 'Cruze', 2019, 'Gray', 27000, 14999.99, FALSE),
('JHMFA16586S654321', 'Honda', 'Civic', 2021, 'Blue', 12000, 19999.99, FALSE),
('1FTFW1EF1EFA12345', 'Ford', 'F-150', 2022, 'Black', 10000, 38999.99, FALSE),
('2C3CDXHG5JH543210', 'Dodge', 'Charger', 2018, 'Red', 50000, 22999.99, TRUE),
('1N4AL3AP9JC765432', 'Nissan', 'Altima', 2020, 'White', 25000, 18999.99, FALSE),
('3C6UR5FL1JG876543', 'Ram', '1500', 2021, 'Silver', 18000, 34999.99, FALSE),
('WBA3A9C59DF123456', 'BMW', '328i', 2019, 'Black', 28000, 28999.99, TRUE),
('SALVP2BG4FH654321', 'Land Rover', 'Range Rover Evoque', 2020, 'Gray', 22000, 39999.99, FALSE),
('JM1BL1UG4A1234567', 'Mazda', 'Mazda3', 2021, 'Blue', 14000, 20999.99, FALSE);


CREATE TABLE inventory (
    dealership_id INT NOT NULL,
    VIN VARCHAR(17) NOT NULL,
    PRIMARY KEY (dealership_id, VIN),
    FOREIGN KEY (dealership_id) REFERENCES dealerships(dealership_id),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);
INSERT INTO inventory (dealership_id, VIN) VALUES
(1, 'WBA3A9C59DF123456'),
(1, 'SALVP2BG4FH654321'),
(1, 'JM1BL1UG4A1234567'),
(1, 'JHMFA16586S654321'),
(1, '5NPE24AF4FH876543'),
(2, '3VWFE21C04M765432'),
(2, '3C6UR5FL1JG876543'),
(2, '2T1BURHE5JC123456'),
(2, '1N4AL3AP9JC765432'),
(2, '1HGCM82633A004352'),
(3, '1G1BE5SM5J7123456'),
(3, '1FTFW1EF1EFA12345'),
(3, '1FAFP404X1F192837'),
(3, '3VWFE21C04M765432'),
(3, '1C4RJFBG8JC987654');

CREATE TABLE sales_contracts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    VIN VARCHAR(17) NOT NULL,
    buyer_name VARCHAR(100) NOT NULL,
    buyer_phone VARCHAR(20),
    contract_date DATE NOT NULL,
    sale_price DECIMAL(10 , 2 ) NOT NULL,
    payment_method VARCHAR(50),
    FOREIGN KEY (VIN)
        REFERENCES vehicles (VIN)
);
INSERT INTO sales_contracts (VIN, buyer_name, buyer_phone, contract_date, sale_price, payment_method) VALUES
('1HGCM82633A004352', 'Alice Johnson', '412-555-1234', '2025-11-01', 18500.00, 'Cash'),
('1FAFP404X1F192837', 'Brian Smith', '412-555-5678', '2025-10-15', 25500.00, 'Financing'),
('2T1BURHE5JC123456', 'Carla Martinez', '724-555-8765', '2025-09-20', 17800.00, 'Lease'),
('3VWFE21C04M765432', 'David Lee', '412-555-4321', '2025-11-10', 14000.00, 'Cash'),
('5NPE24AF4FH876543', 'Emily Davis', '412-555-2468', '2025-08-30', 21000.00, 'Financing');











