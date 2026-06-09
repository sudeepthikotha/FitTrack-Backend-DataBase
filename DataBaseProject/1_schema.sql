-- 1. Create and select the database
CREATE DATABASE FitTrackDB;
USE FitTrackDB;

-- 2. Create Users Table
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    join_date DATE NOT NULL
);

-- 3. Create Trainers Table
CREATE TABLE Trainers (
    trainer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(50) NOT NULL
);

-- 4. Create Schedule Slots Table
CREATE TABLE Slots (
    slot_id INT AUTO_INCREMENT PRIMARY KEY,
    trainer_id INT,
    slot_date DATE NOT NULL,
    slot_time TIME NOT NULL,
    status VARCHAR(20) DEFAULT 'Available',
    FOREIGN KEY (trainer_id) REFERENCES Trainers(trainer_id) ON DELETE CASCADE
);

-- 5. Create Bookings Table
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    slot_id INT,
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (slot_id) REFERENCES Slots(slot_id) ON DELETE CASCADE
);