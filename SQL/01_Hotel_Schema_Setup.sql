-- HOTEL MANAGEMENT SYSTEM - POSTGRESQL SCHEMA + SAMPLE DATA

-- Drop tables if they exist (optional for clean re-run)
DROP TABLE IF EXISTS booking_commercials;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS users;

-- USERS TABLE
CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address TEXT
);

-- Sample User Data
INSERT INTO users (user_id, name, phone_number, mail_id, billing_address) VALUES
('21wrcxuy-67erfn', 'John Doe', '97XXXXXXXX', 'john.doe@example.com', 'XX, Street Y, ABC City'),
('98ujk23d-sd89sd', 'Alice Mary', '98XXXXXXXX', 'alice@example.com', '12, Park Lane, Delhi'),
('12uhsd72-sdf72h', 'Robert King', '96XXXXXXXX', 'robert@example.com', '44, MG Road, Bangalore'),
('as89dh23-asd89h', 'Priya Menon', '95XXXXXXXX', 'priya@example.com', '78, Anna Salai, Chennai');

-- ITEMS TABLE
CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate NUMERIC(10,2)
);

-- Sample Items
INSERT INTO items (item_id, item_name, item_rate) VALUES
('itm-a9e8-q8fu', 'Tawa Paratha', 18),
('itm-a07vh-aer8', 'Mix Veg', 89),
('itm-w978-23u4', 'Paneer Butter Masala', 150),
('itm-hf923-23rf', 'Jeera Rice', 60),
('itm-23sd8-sdf3', 'Dal Fry', 75);

-- BOOKINGS TABLE
CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date TIMESTAMP,
    room_no VARCHAR(50),
    user_id VARCHAR(50) REFERENCES users(user_id)
);

-- Sample Booking Data
INSERT INTO bookings (booking_id, booking_date, room_no, user_id) VALUES
('bk-09f3e-95hj', '2021-09-23 07:36:48', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'),
('bk-q034-q4o', '2021-09-23 10:05:10', 'rm-99sd-82jh', '98ujk23d-sd89sd'),
('bk-23uh-asd2', '2021-11-05 14:22:11', 'rm-hh77-1as2', '12uhsd72-sdf72h'),
('bk-89hj-k89d', '2021-11-25 18:45:33', 'rm-abc9-pp22', 'as89dh23-asd89h'),
('bk-1111-aaaa', '2021-10-02 09:16:05', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'),
('bk-oct-1001', '2021-10-10 12:00:00', 'rm-oct-01', '21wrcxuy-67erfn'),
('bk-oct-1002', '2021-10-20 18:30:00', 'rm-oct-02', '98ujk23d-sd89sd');

-- BOOKING_COMMERCIALS TABLE
CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50) REFERENCES bookings(booking_id),
    bill_id VARCHAR(50),
    bill_date TIMESTAMP,
    item_id VARCHAR(50) REFERENCES items(item_id),
    item_quantity NUMERIC(10,2)
);

-- Sample Booking Commercials
INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity) VALUES
('q34r-3q4o8-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu', 3),
('q3o4-ahf32-o2u4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1),
('134lr-oyfo8-3qk4', 'bk-q034-q4o', 'bl-34qhd-r7h8', '2021-09-23 12:05:37', 'itm-w978-23u4', 0.5),
('1q34r-23k4-8u4o', 'bk-23uh-asd2', 'bl-98hds-23jd', '2021-11-05 15:10:45', 'itm-hf923-23rf', 2),
('2q34r-23k4-8u4o', 'bk-23uh-asd2', 'bl-98hds-23jd', '2021-11-05 15:10:45', 'itm-23sd8-sdf3', 1),
('3q34r-23k4-8u4o', 'bk-89hj-k89d', 'bl-56hds-12jd', '2021-11-25 19:00:12', 'itm-a07vh-aer8', 2),
('oct-x-001', 'bk-oct-1001', 'bl-oct-1001', '2021-10-10 13:00:00', 'itm-w978-23u4', 5),
('oct-x-002', 'bk-oct-1001', 'bl-oct-1001', '2021-10-10 13:05:00', 'itm-23sd8-sdf3', 5),
('oct-y-001', 'bk-oct-1002', 'bl-oct-1002', '2021-10-20 19:00:00', 'itm-w978-23u4', 8);
