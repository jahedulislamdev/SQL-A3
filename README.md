# Vehicle Rental Management System (SQL)

## Project Overview

This project defines a relational database schema for a **Vehicle Rental Management System**. It manages the lifecycle of rental operations, including user management (admins and customers), vehicle inventory tracking, and booking processing.

The project is implemented in **PostgreSQL** and includes scripts for schema creation, data seeding, and analytical reporting.

## Database Schema

The system consists of three core tables interconnected via Foreign Keys:

### 1. `users`

Stores account information for all system users.

-   **Key Attributes:** `user_id` (PK), `email`, `role` (Admin/Customer).
-   **Constraints:** Passwords must be at least 6 characters long; emails must be unique.

### 2. `vehicles`

Maintains the inventory of vehicles available for rent.

-   **Key Attributes:** `vehicle_id` (PK), `type` (Car, Bike, Truck), `status` (Available, Rented, Maintenance), `rental_price`.
-   **Constraints:** Registration numbers must be unique.

### 3. `bookings`

Links users to vehicles for specific timeframes.

-   **Key Attributes:** `booking_id` (PK), `start_date`, `end_date`, `total_cost`.
-   **Relationships:** \* Many-to-One relationship with `users`.
    -   Many-to-One relationship with `vehicles`. 
ERD Public Link: https://drawsql.app/teams/jisahn/diagrams/vehicle-rental-system
## Query Capabilities

The included `queries.sql` file provides solutions for the following business questions:

1.  **Booking Reports:** Generates a comprehensive view joining Booking, Customer, and Vehicle data.
2.  **Inventory Analysis:** Identifies "dead stock" by finding vehicles that have never been booked using `NOT EXISTS` logic.
3.  **Availability Check:** Filters inventory to find specific vehicle types (e.g., Cars) that are currently available.
4.  **Performance Metrics:** Aggregates booking data to identify popular vehicles (filtering for vehicles with high booking counts).

## Queries & Solutions

Below are the key business questions addressed by this project, along with the SQL code used to solve them.

### Query 1: Retrieve Detailed Booking Information
**Requirement:** Retrieve booking information along with the associated Customer name and Vehicle name.
**Solution:**
```sql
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
INNER JOIN vehicles v USING(vehicle_id);

```
### Query 2: Identify Unused Inventory
**Requirement:** Find all vehicles that have never been booked.
**Solution:**
```sql
SELECT * FROM vehicles v
WHERE NOT EXISTS 
  (SELECT 1 FROM bookings b
  WHERE b.vehicle_id = v.vehicle_id);
 
```
### Query 3: Retrieve Available Vehicles by Type
**Requirement:** Retrieve all available vehicles of a specific type (e.g., cars). This query helps users find inventory that is ready for immediate rental.

**Solution:**
```sql
SELECT * FROM vehicles WHERE status = 'available' AND type = 'car';

```
### Query 4: Find Frequently Booked Vehicles
**Requirement:** Find the total number of bookings for each vehicle and display only those vehicles that have more than 2 bookings. This is useful for identifying high-demand inventory.

**Solution:**
```sql
SELECT 
    v.name, 
    COUNT(*) AS "Total Number of Bookings" 
FROM vehicles v 
INNER JOIN bookings b USING(vehicle_id)
GROUP BY v.name 
HAVING COUNT(*) > 2;

``` 
1.  Ensure **PostgreSQL** is installed on your machine.
2.  Open your SQL tool (pgAdmin, DBeaver, or psql).
3.  Execute the script in `queries.sql` sequentially:
    -   **Step 1:** Run the `CREATE TYPE` and `CREATE TABLE` commands.
    -   **Step 2:** Run the `INSERT` statements to populate the database with sample data.
    -   **Step 3:** Execute the individual `SELECT` queries to view the reports.

 
