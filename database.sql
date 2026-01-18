-- Create database
CREATE DATABASE IF NOT EXISTS disaster_db;
USE disaster_db;

-- Module 1: Alert System table
CREATE TABLE IF NOT EXISTS alerts (
  alert_id INT AUTO_INCREMENT PRIMARY KEY,
  disaster_type VARCHAR(50),
  location VARCHAR(100),
  alert_message VARCHAR(255),
  alert_time DATETIME
);

-- Module 2: Location Tracker table
CREATE TABLE IF NOT EXISTS user_locations (
  user_id INT,
  user_name VARCHAR(50),
  latitude DECIMAL(10,6),
  longitude DECIMAL(10,6),
  last_updated DATETIME
);

-- Module 3: Rescue Dashboard table
CREATE TABLE IF NOT EXISTS rescue_tasks (
  task_id INT AUTO_INCREMENT PRIMARY KEY,
  disaster_type VARCHAR(50),
  location VARCHAR(100),
  assigned_team VARCHAR(50),
  task_status VARCHAR(30)
);

-- Insert sample data
INSERT INTO alerts (disaster_type, location, alert_message, alert_time) VALUES
('Flood', 'Chennai', 'Heavy flood warning issued in low-lying areas', '2025-01-10 08:30:00'),
('Earthquake', 'Delhi', 'Earthquake 5.2 magnitude — seek open space', '2025-01-10 09:15:00'),
('Cyclone', 'Mumbai', 'Cyclone expected within 12 hours — prepare to evacuate', '2025-01-10 10:00:00');

INSERT INTO user_locations (user_id, user_name, latitude, longitude, last_updated) VALUES
(101, 'Rahul', 13.082700, 80.270700, '2025-01-10 10:05:00'),
(102, 'Sneha', 28.704100, 77.102500, '2025-01-10 10:10:00'),
(103, 'Arjun', 19.076000, 72.877700, '2025-01-10 10:12:00');

INSERT INTO rescue_tasks (disaster_type, location, assigned_team, task_status) VALUES
('Flood', 'Chennai', 'Team A', 'Assigned'),
('Earthquake', 'Delhi', 'Team B', 'In-Progress'),
('Cyclone', 'Mumbai', 'Team C', 'Completed');
