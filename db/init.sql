-- =====================================================================
-- Online Car Showroom (Project ID 48) - MySQL reference script
-- AJP Workshop (BCSE0556)
--
-- NOTE: The application creates the database and tables automatically
-- (spring.jpa.hibernate.ddl-auto=update + createDatabaseIfNotExist=true).
-- This script is provided for reference / manual setup only.
-- =====================================================================

CREATE DATABASE IF NOT EXISTS car_showroom;
USE car_showroom;

-- Users (admins and customers). Passwords are BCrypt hashes.
CREATE TABLE IF NOT EXISTS users (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    full_name   VARCHAR(60)  NOT NULL,
    email       VARCHAR(80)  NOT NULL UNIQUE,
    password    VARCHAR(100) NOT NULL,
    phone       VARCHAR(10)  NOT NULL,
    role        VARCHAR(20)  NOT NULL,
    created_at  DATETIME     NOT NULL
);

-- Cars listed in the showroom
CREATE TABLE IF NOT EXISTS cars (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    brand       VARCHAR(40)  NOT NULL,
    model       VARCHAR(40)  NOT NULL,
    car_year    INT          NOT NULL,
    price       DECIMAL(12,2) NOT NULL,
    fuel_type   VARCHAR(15)  NOT NULL,
    transmission VARCHAR(15) NOT NULL,
    color       VARCHAR(30)  NOT NULL,
    image_url   VARCHAR(255) NOT NULL,
    description VARCHAR(1000),
    status      VARCHAR(15)  NOT NULL,
    created_at  DATETIME     NOT NULL
);

-- Purchase orders (named 'orders' since ORDER is a reserved SQL keyword)
CREATE TABLE IF NOT EXISTS orders (
    id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    car_id         BIGINT NOT NULL,
    customer_id    BIGINT NOT NULL,
    customer_name  VARCHAR(60)  NOT NULL,
    customer_phone VARCHAR(10)  NOT NULL,
    address        VARCHAR(250) NOT NULL,
    payment_method VARCHAR(10)  NOT NULL,
    total_amount   DECIMAL(12,2) NOT NULL,
    status         VARCHAR(15)  NOT NULL,
    order_date     DATETIME     NOT NULL,
    CONSTRAINT fk_order_car FOREIGN KEY (car_id) REFERENCES cars (id),
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES users (id)
);

-- Test drive bookings
CREATE TABLE IF NOT EXISTS test_drives (
    id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    car_id         BIGINT NOT NULL,
    customer_id    BIGINT NOT NULL,
    name           VARCHAR(60) NOT NULL,
    phone          VARCHAR(10) NOT NULL,
    preferred_date DATE        NOT NULL,
    time_slot      VARCHAR(255) NOT NULL,
    status         VARCHAR(15) NOT NULL,
    created_at     DATETIME    NOT NULL,
    CONSTRAINT fk_td_car FOREIGN KEY (car_id) REFERENCES cars (id),
    CONSTRAINT fk_td_customer FOREIGN KEY (customer_id) REFERENCES users (id)
);

-- =====================================================================
-- Sample rows (the application also seeds richer demo data on start)
-- =====================================================================
-- INSERT INTO users (full_name, email, password, phone, role, created_at)
-- VALUES ('Showroom Admin', 'admin@primemotors.com',
--         '$2a$10$<bcrypt-hash-of-admin123>', '9999999999', 'ADMIN', NOW());
