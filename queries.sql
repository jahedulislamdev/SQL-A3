-- create all tables 
CREATE TYPE user_role AS ENUM ('admin', 'customer');
create table users(
  user_id serial primary key,
  name varchar(50) not null,
  email varchar(100) unique not null,
  password text not null check(char_length (password) >=6),
  phone varchar(20) not null,
  role user_role not null 
);
create type vehicle_type as enum ('car','bike','truck');
create type vehicle_status as enum ('available','rented','maintenance');
create table vehicles (
  vehicle_id serial primary key,
  name varchar(50) not null,
  type vehicle_type not null,
  model varchar(20) not null,
  registration_number varchar(50) unique not null,
  rental_price int not null,
  staus vehicle_status not null
)
create type booking_status as enum ('pending','confirmed','completed','cancelled')
create table bookings (
  booking_id serial primary key,
  user_id int references users(user_id) not null,
  vehicle_id int references vehicles(vehicle_id) not null,
  start_date date not null,
  end_date date not null,
  status booking_status not null,
  total_cost int not null
);


--Insert dummy data
  
INSERT INTO users (name, email, password, phone, role) VALUES
('Alice Johnson', 'alice@example.com', 'secure_pass123', '555-0101', 'admin'),
('Bob Smith', 'bob.smith@gmail.com', 'password987', '555-0102', 'customer'),
('Charlie Davis', 'charlie.d@yahoo.com', 'charlie_77', '555-0103', 'customer');

INSERT INTO vehicles (name, type, model, registration_number, rental_price, staus) VALUES
('Tesla Model 3', 'car', '2023', 'ABC-1234', 150, 'available'),
('Yamaha R1', 'bike', '2022', 'BIKE-99', 50, 'available'),
('Ford F-150', 'truck', '2021', 'TRK-5678', 200, 'maintenance'),
('Honda Civic', 'car', '2022', 'XYZ-9876', 80, 'rented');

INSERT INTO bookings (user_id, vehicle_id, start_date, end_date, status, total_cost) VALUES
(2, 4, '2023-05-01', '2023-05-05', 'confirmed', 520),
(2, 4, '2023-10-01', '2023-10-05', 'completed', 320),
(3, 1, '2023-11-15', '2023-11-17', 'confirmed', 300),
(2, 2, '2023-12-01', '2023-12-02', 'pending', 50);


-- Query 1 : Retrieve booking information along with: Customer name & Vehicle name 
SELECT 
    b.booking_id,
    b.user_id,
    b.vehicle_id,
    b.start_date,
    b.end_date,
    b.status,
    b.total_cost,
    u.name AS "Customer name",
    v.name AS "Vehicle name"
FROM bookings b
INNER JOIN users u USING(user_id)
INNER JOIN vehicles v USING(vehicle_id)

-- Query 2. Find all vehicles that have never been booked.
-- alter table vehicles rename column staus to status
SELECT * FROM vehicles v
WHERE NOT EXISTS 
  (SELECT 1 FROM bookings b
  WHERE b.vehicle_id = v.vehicle_id);

-- Query 3. Retrieve all available vehicles of a specific type (e.g. cars). 
SELECT * FROM vehicles WHERE status = 'available' AND type = 'car';

-- Query 4. Find the total number of bookings for each vehicle and display only those vehicles that have more than 2 bookings.
SELECT v.name , count(*) AS "Total Number of Bookings" 
  FROM vehicles v 
  INNER JOIN bookings b USING(vehicle_id)
  GROUP BY v.name HAVING count(*) > 2;