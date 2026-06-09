USE FitTrackDB;

SELECT 
    b.booking_id AS 'Booking ID',
    u.name AS 'Student Name',
    t.name AS 'Trainer Name',
    t.specialization AS 'Class Type',
    s.slot_date AS 'Date',
    s.slot_time AS 'Time'
FROM Bookings b
INNER JOIN Users u ON b.user_id = u.user_id
INNER JOIN Slots s ON b.slot_id = s.slot_id
INNER JOIN Trainers t ON s.trainer_id = t.trainer_id;