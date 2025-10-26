-- Dummy data for users table
-- Run this script in PostgreSQL to insert sample users

INSERT INTO users (username, email, password, first_name, last_name, phone_number, created_at, updated_at) VALUES
('john_doe', 'john.doe@email.com', 'password123', 'John', 'Doe', '1234567890', NOW(), NOW()),
('jane_smith', 'jane.smith@email.com', 'password456', 'Jane', 'Smith', '0987654321', NOW(), NOW()),
('mike_wilson', 'mike.wilson@email.com', 'password789', 'Mike', 'Wilson', '1122334455', NOW(), NOW()),
('sarah_jones', 'sarah.jones@email.com', 'password101', 'Sarah', 'Jones', '5566778899', NOW(), NOW()),
('alex_brown', 'alex.brown@email.com', 'password202', 'Alex', 'Brown', '9988776655', NOW(), NOW()),
('emma_davis', 'emma.davis@email.com', 'password303', 'Emma', 'Davis', '4433221100', NOW(), NOW()),
('david_miller', 'david.miller@email.com', 'password404', 'David', 'Miller', '6677889900', NOW(), NOW()),
('lisa_garcia', 'lisa.garcia@email.com', 'password505', 'Lisa', 'Garcia', '3344556677', NOW(), NOW()),
('tom_anderson', 'tom.anderson@email.com', 'password606', 'Tom', 'Anderson', '7788990011', NOW(), NOW()),
('anna_taylor', 'anna.taylor@email.com', 'password707', 'Anna', 'Taylor', '2233445566', NOW(), NOW());

-- Verify the data was inserted
SELECT COUNT(*) as total_users FROM users;
SELECT id, username, email, first_name, last_name FROM users LIMIT 5;
