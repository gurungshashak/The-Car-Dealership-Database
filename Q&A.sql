USE cars;
-- 1. Get all dealerships
SELECT * FROM cars.dealerships;

-- 2. Find all vehicles for a specific dealership
SELECT v.VIN, v.Make, v.Model, v.Year, v.Color, v.Mileage, v.Price, v.SOLD
FROM inventory i
JOIN vehicles v ON i.VIN = v.VIN
WHERE i.dealership_id = 1;


-- 3. Find a car by VIN=

SELECT VIN, Make, Model, Year, Color, Mileage, Price, SOLD
FROM vehicles
WHERE VIN = '1HGCM82633A004352';


-- 4. Find the dealership where a certain car is located, by VIN

SELECT d.dealership_id, d.Username, d.address, d.phone
FROM inventory i
JOIN dealerships d ON i.dealership_id = d.dealership_id
WHERE i.VIN = '2T1BURHE5JC123456';

-- 5. Find all Dealerships that have a certain car type (i.e. Red Ford Mustang)

SELECT DISTINCT d.dealership_id, d.Username, d.address, d.phone
FROM vehicles v
JOIN inventory i ON v.VIN = i.VIN
JOIN dealerships d ON i.dealership_id = d.dealership_id
WHERE v.Make = 'Honda'
  AND v.Model = 'Civic'
  AND v.Color = 'Blue';


-- 6. Get all sales information for a specific dealer for a specific date range

SELECT sc.id AS contract_id,
       sc.contract_date,
       sc.sale_price,
       sc.payment_method,
       sc.buyer_name,
       sc.buyer_phone,
       v.VIN,
       v.Make,
       v.Model,
       v.Year,
       d.dealership_id,
       d.Username AS dealership_name
FROM sales_contracts sc
JOIN vehicles v ON sc.VIN = v.VIN
JOIN inventory i ON v.VIN = i.VIN
JOIN dealerships d ON i.dealership_id = d.dealership_id
WHERE d.dealership_id 
  AND sc.contract_date BETWEEN '2025-07-10' AND '2025-11-01'
ORDER BY sc.contract_date;