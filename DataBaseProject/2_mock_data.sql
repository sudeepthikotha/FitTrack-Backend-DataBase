USE FitTrackDB;

-- 1. Insert Trainers
INSERT INTO Trainers (name, specialization) VALUES 
('Aarav Sharma', 'Yoga'),
('Ananya Iyer', 'HIIT'),
('Rohan Verma', 'Yoga');

-- 2. Insert Users
INSERT INTO Users (name, email, join_date) VALUES 
('Amit Patel', 'amit@email.com', '2026-01-15'),
('Priya Rai', 'priya@email.com', '2026-02-20'),
('Vikram Singh', 'vikram@email.com', '2026-05-10'),
('Sneha Reddy', 'sneha@email.com', '2026-06-01');

-- 3. Insert Available & Booked Slots
INSERT INTO Slots (trainer_id, slot_date, slot_time, status) VALUES 
(1, '2026-06-15', '07:00:00', 'Booked'),
(1, '2026-06-15', '08:00:00', 'Available'),
(2, '2026-06-15', '18:00:00', 'Booked'),
(3, '2026-06-16', '06:30:00', 'Booked');

-- 4. Insert Bookings (Connecting users to slots)
INSERT INTO Bookings (user_id, slot_id) VALUES 
(1, 1), -- Amit booked Aarav's 7 AM Yoga
(2, 3), -- Priya booked Ananya's 6 PM HIIT
(3, 4); -- Vikram booked Rohan's 6:30 AM Yoga