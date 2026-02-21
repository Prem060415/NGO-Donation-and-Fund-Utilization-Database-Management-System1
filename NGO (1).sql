CREATE DATABASE NGO_Management;
USE NGO_Management;

CREATE TABLE Donor (
    donor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    address TEXT
);
CREATE TABLE Project (
    project_id INT AUTO_INCREMENT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    allocated_budget DECIMAL(15,2) NOT NULL
);
CREATE TABLE Donation (
    donation_id INT AUTO_INCREMENT PRIMARY KEY,
    donor_id INT NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    donation_date DATE NOT NULL,
    payment_mode ENUM('Cash','Online','Cheque') NOT NULL,
    FOREIGN KEY (donor_id) REFERENCES Donor(donor_id) ON DELETE CASCADE
);
CREATE TABLE Fund_Utilization (
    utilization_id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT NOT NULL,
    amount_used DECIMAL(15,2) NOT NULL,
    utilization_date DATE NOT NULL,
    description TEXT,
    FOREIGN KEY (project_id) REFERENCES Project(project_id) ON DELETE CASCADE
);
CREATE TABLE NGO_User (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('Admin','Staff') NOT NULL
);
INSERT INTO Donor (name, email, phone, address) VALUES
('Prem Lavania', 'prem@example.com', '9876543210', 'Mumbai, India'),
('Sahil Shukla', 'sahil@example.com', '9123456789', 'Thane, India'),
('Aditi Sharma', 'aditi@example.com', '9988776655', 'Delhi, India'),
('Rohit Mehta', 'rohit@example.com', '8899776655', 'Pune, India'),
('Neha Verma', 'neha@example.com', '7766554433', 'Bangalore, India');

INSERT INTO Donation (donor_id, amount, donation_date, payment_mode) VALUES
(1, 5000.00, '2025-02-10', 'Online'),
(2, 2500.00, '2025-02-12', 'Cash'),
(3, 7000.00, '2025-02-15', 'Cheque'),
(4, 3000.00, '2025-02-18', 'Online'),
(5, 1500.00, '2025-02-20', 'Cash'),
(1, 2000.00, '2025-02-22', 'Online');
INSERT INTO Fund_Utilization (project_id, amount_used, utilization_date, description) VALUES
(1, 1200.00, '2025-02-14', 'Purchased textbooks and stationery'),
(1, 2500.00, '2025-03-01', 'Teacher training program'),
(2, 4000.00, '2025-03-05', 'Water filter installation'),
(3, 3500.00, '2025-03-10', 'Medical supplies purchase'),
(2, 1800.00, '2025-03-15', 'Maintenance of water pumps');

INSERT INTO NGO_User (username, password, role) VALUES
('admin1', 'admin@123', 'Admin'),
('staff1', 'staff@123', 'Staff');

SELECT donor_id, SUM(amount) AS total_donated
FROM Donation
GROUP BY donor_id
HAVING SUM(amount) > 3000;

SELECT donor_id, SUM(amount) AS total_donated
FROM Donation
GROUP BY donor_id
HAVING SUM(amount) > 3000;
SELECT * FROM Project_Summary;
START TRANSACTION;
INSERT INTO Donation (donor_id, amount, donation_date, payment_mode)
VALUES (3, 1000.00, '2025-02-25', 'Online');
COMMIT;
START TRANSACTION;

INSERT INTO Fund_Utilization (project_id, amount_used, utilization_date, description)
VALUES (1, 999999.00, '2025-03-20', 'Test excessive utilization');

ROLLBACK;






