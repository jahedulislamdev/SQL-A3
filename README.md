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

## Query Capabilities

The included `queries.sql` file provides solutions for the following business questions:

1.  **Booking Reports:** Generates a comprehensive view joining Booking, Customer, and Vehicle data.
2.  **Inventory Analysis:** Identifies "dead stock" by finding vehicles that have never been booked using `NOT EXISTS` logic.
3.  **Availability Check:** Filters inventory to find specific vehicle types (e.g., Cars) that are currently available.
4.  **Performance Metrics:** Aggregates booking data to identify popular vehicles (filtering for vehicles with high booking counts).

## How to Run

1.  Ensure **PostgreSQL** is installed on your machine.
2.  Open your SQL tool (pgAdmin, DBeaver, or psql).
3.  Execute the script in `queries.sql` sequentially:
    -   **Step 1:** Run the `CREATE TYPE` and `CREATE TABLE` commands.
    -   **Step 2:** Run the `INSERT` statements to populate the database with sample data.
    -   **Step 3:** Execute the individual `SELECT` queries to view the reports.

## Author

[Your Name/Organization]
