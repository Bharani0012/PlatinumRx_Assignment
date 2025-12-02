-- drop tables
DROP TABLE IF EXISTS expenses;
DROP TABLE IF EXISTS clinic_sales;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS clinics;

-- clinics table
CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

-- sample clinics
INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-0100001', 'XYZ Clinic', 'Mumbai', 'Maharashtra', 'India'),
('cnc-0100002', 'HealthPlus Clinic', 'Mumbai', 'Maharashtra', 'India'),
('cnc-0100003', 'CareWell Clinic', 'Delhi', 'Delhi', 'India'),
('cnc-0100004', 'GreenLife Clinic', 'Bangalore', 'Karnataka', 'India');

-- customer table
CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(20)
);

-- sample customers
INSERT INTO customer (uid, name, mobile) VALUES
('bk-09f3e-95hj', 'Jon Doe', '97XXXXXXXX'),
('uid-002', 'Alice Smith', '98XXXXXXXX'),
('uid-003', 'Rahul Verma', '99XXXXXXXX'),
('uid-004', 'Priya Menon', '95XXXXXXXX');

-- clinic_sales table
CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount NUMERIC(12,2),
    datetime TIMESTAMP,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- sample sales
INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('ord-001', 'bk-09f3e-95hj', 'cnc-0100001', 24999, '2021-09-23 12:03:22', 'sodat'),
('ord-002', 'uid-002', 'cnc-0100001', 12000, '2021-09-25 14:10:00', 'walkin'),
('ord-003', 'uid-003', 'cnc-0100002', 18000, '2021-11-10 16:11:00', 'online'),
('ord-004', 'uid-004', 'cnc-0100003', 9000,  '2021-11-18 10:05:00', 'walkin'),
('ord-005', 'uid-003', 'cnc-0100004', 32000, '2021-11-20 18:00:00', 'sodat'),
('ord-006', 'uid-002', 'cnc-0100002', 5000, '2021-11-15 11:00:00', 'walkin'),
('ord-007', 'bk-09f3e-95hj', 'cnc-0100001', 8000, '2021-11-12 10:00:00', 'online');

-- expenses table
CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(200),
    amount NUMERIC(12,2),
    datetime TIMESTAMP,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- sample expenses
INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('exp-001', 'cnc-0100001', 'first-aid supplies', 557, '2021-09-23 07:36:48'),
('exp-002', 'cnc-0100001', 'utility bill', 2000, '2021-09-28 10:30:00'),
('exp-003', 'cnc-0100002', 'equipment repair', 3000, '2021-11-12 12:00:00'),
('exp-004', 'cnc-0100003', 'staff wages', 7000, '2021-11-19 09:00:00'),
('exp-005', 'cnc-0100004', 'electricity', 1500, '2021-11-21 11:00:00'),
('exp-006', 'cnc-0100002', 'extra supplies', 2000, '2021-11-16 09:00:00'),
('exp-007', 'cnc-0100001', 'misc expense', 1000, '2021-11-12 12:00:00');
