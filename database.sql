USE digital_vehicle_system;

CREATE TABLE IF NOT EXISTS users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  uid VARCHAR(50),
  full_name VARCHAR(100),
  email VARCHAR(100),
  mobile VARCHAR(20),
  username VARCHAR(50) UNIQUE,
  password VARCHAR(100),
  role VARCHAR(30),
  address VARCHAR(255),
  city VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS admin (
  admin_id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50),
  password VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS vehicles (
  vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
  owner_id INT,
  vehicle_number VARCHAR(20) UNIQUE,
  vehicle_type VARCHAR(50),
  brand VARCHAR(50),
  model VARCHAR(50),
  engine_no VARCHAR(50),
  chassis_no VARCHAR(50),
  registration_date DATE,
  status VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE IF NOT EXISTS licenses (
  license_id INT AUTO_INCREMENT PRIMARY KEY,
  owner_id INT,
  license_number VARCHAR(50) UNIQUE,
  license_type VARCHAR(50),
  issue_date DATE,
  expiry_date DATE,
  status VARCHAR(20) DEFAULT 'Pending'
);

CREATE TABLE IF NOT EXISTS traffic_challans (
  challan_id INT AUTO_INCREMENT PRIMARY KEY,
  vehicle_number VARCHAR(20),
  owner_name VARCHAR(100),
  violation_type VARCHAR(100),
  fine_amount DECIMAL(10,2),
  location VARCHAR(100),
  challan_date DATE,
  status VARCHAR(20) DEFAULT 'Unpaid',
  officer_id INT
);

CREATE TABLE IF NOT EXISTS insurance_policies (
  policy_id INT AUTO_INCREMENT PRIMARY KEY,
  policy_name VARCHAR(100),
  vehicle_type VARCHAR(50),
  insurance_company VARCHAR(100),
  policy_type VARCHAR(50),
  coverage_details TEXT,
  premium_amount DECIMAL(10,2),
  policy_duration VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS vehicle_insurance_applications (
  application_id INT AUTO_INCREMENT PRIMARY KEY,
  vehicle_number VARCHAR(20),
  owner_id INT,
  policy_id INT,
  instype VARCHAR(50),
  status VARCHAR(20) DEFAULT 'Pending',
  applied_date DATE DEFAULT (CURDATE())
);

CREATE TABLE IF NOT EXISTS pollution_certificates (
  pc_id INT AUTO_INCREMENT PRIMARY KEY,
  vehicle_number VARCHAR(20),
  status VARCHAR(20) DEFAULT 'Pending',
  pcb_officer_id INT,
  issue_date DATE,
  expiry_date DATE
);

CREATE TABLE IF NOT EXISTS vehicle_complaints (
  complaint_id INT AUTO_INCREMENT PRIMARY KEY,
  vehicle_number VARCHAR(20),
  owner_id INT,
  complaint_type VARCHAR(100),
  description TEXT,
  status VARCHAR(20) DEFAULT 'Pending',
  complaint_date DATE DEFAULT (CURDATE())
);

CREATE TABLE IF NOT EXISTS feedback (
  feedback_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  department VARCHAR(50),
  message TEXT,
  rating INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
