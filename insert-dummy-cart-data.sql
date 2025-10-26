-- Dummy data for cart system
-- Run this script in PostgreSQL to insert sample cart data
-- This script creates realistic cart scenarios for testing the /api/cart endpoints

-- First, let's create some carts for different users
-- Note: These user IDs should exist in your users table (from insert-dummy-users.sql)

INSERT INTO carts (user_id, total_amount, item_count, is_active, created_at, updated_at) VALUES
-- Active carts with items
(1, 0.00, 0, true, NOW() - INTERVAL '2 days', NOW() - INTERVAL '1 hour'),
(2, 0.00, 0, true, NOW() - INTERVAL '1 day', NOW() - INTERVAL '30 minutes'),
(3, 0.00, 0, true, NOW() - INTERVAL '3 hours', NOW() - INTERVAL '15 minutes'),
(4, 0.00, 0, true, NOW() - INTERVAL '6 hours', NOW() - INTERVAL '5 minutes'),
(5, 0.00, 0, true, NOW() - INTERVAL '1 day', NOW() - INTERVAL '2 hours'),

-- Some inactive/checked out carts
(6, 0.00, 0, false, NOW() - INTERVAL '5 days', NOW() - INTERVAL '4 days'),
(7, 0.00, 0, false, NOW() - INTERVAL '3 days', NOW() - INTERVAL '2 days'),
(8, 0.00, 0, false, NOW() - INTERVAL '1 week', NOW() - INTERVAL '6 days'),

-- More active carts
(9, 0.00, 0, true, NOW() - INTERVAL '4 hours', NOW() - INTERVAL '1 hour'),
(10, 0.00, 0, true, NOW() - INTERVAL '2 hours', NOW() - INTERVAL '30 minutes');

-- Now let's add cart items to these carts
-- Cart 1 (User 1) - Electronics shopping cart
INSERT INTO cart_items (cart_id, product_id, product_name, price, quantity, total_price, created_at, updated_at) VALUES
(1, 1, 'MacBook Pro 16"', 2499.99, 1, 2499.99, NOW() - INTERVAL '2 days', NOW() - INTERVAL '1 hour'),
(1, 2, 'iPhone 15 Pro', 999.99, 1, 999.99, NOW() - INTERVAL '2 days', NOW() - INTERVAL '1 hour'),
(1, 5, 'iPad Air', 599.99, 1, 599.99, NOW() - INTERVAL '1 day', NOW() - INTERVAL '1 hour');

-- Cart 2 (User 2) - Clothing shopping cart
INSERT INTO cart_items (cart_id, product_id, product_name, price, quantity, total_price, created_at, updated_at) VALUES
(2, 6, 'Nike Air Max 270', 150.00, 2, 300.00, NOW() - INTERVAL '1 day', NOW() - INTERVAL '30 minutes'),
(2, 7, 'Levi''s 501 Jeans', 89.99, 1, 89.99, NOW() - INTERVAL '1 day', NOW() - INTERVAL '30 minutes'),
(2, 8, 'Adidas Ultraboost 22', 180.00, 1, 180.00, NOW() - INTERVAL '1 day', NOW() - INTERVAL '30 minutes'),
(2, 9, 'Uniqlo Heattech T-Shirt', 19.99, 3, 59.97, NOW() - INTERVAL '1 day', NOW() - INTERVAL '30 minutes');

-- Cart 3 (User 3) - Home & Garden shopping cart
INSERT INTO cart_items (cart_id, product_id, product_name, price, quantity, total_price, created_at, updated_at) VALUES
(3, 11, 'Dyson V15 Detect', 649.99, 1, 649.99, NOW() - INTERVAL '3 hours', NOW() - INTERVAL '15 minutes'),
(3, 12, 'Instant Pot Duo', 99.99, 1, 99.99, NOW() - INTERVAL '3 hours', NOW() - INTERVAL '15 minutes'),
(3, 13, 'Philips Hue Starter Kit', 199.99, 1, 199.99, NOW() - INTERVAL '3 hours', NOW() - INTERVAL '15 minutes');

-- Cart 4 (User 4) - Books shopping cart
INSERT INTO cart_items (cart_id, product_id, product_name, price, quantity, total_price, created_at, updated_at) VALUES
(4, 16, 'The Psychology of Money', 16.99, 1, 16.99, NOW() - INTERVAL '6 hours', NOW() - INTERVAL '5 minutes'),
(4, 17, 'Atomic Habits', 18.99, 2, 37.98, NOW() - INTERVAL '6 hours', NOW() - INTERVAL '5 minutes'),
(4, 18, 'Clean Code', 45.99, 1, 45.99, NOW() - INTERVAL '6 hours', NOW() - INTERVAL '5 minutes'),
(4, 19, 'Sapiens', 19.99, 1, 19.99, NOW() - INTERVAL '6 hours', NOW() - INTERVAL '5 minutes'),
(4, 20, 'The Lean Startup', 17.99, 1, 17.99, NOW() - INTERVAL '6 hours', NOW() - INTERVAL '5 minutes');

-- Cart 5 (User 5) - Mixed shopping cart
INSERT INTO cart_items (cart_id, product_id, product_name, price, quantity, total_price, created_at, updated_at) VALUES
(5, 3, 'Samsung Galaxy S24', 799.99, 1, 799.99, NOW() - INTERVAL '1 day', NOW() - INTERVAL '2 hours'),
(5, 10, 'Patagonia Fleece Jacket', 129.99, 1, 129.99, NOW() - INTERVAL '1 day', NOW() - INTERVAL '2 hours'),
(5, 21, 'Yeti Rambler Bottle', 35.00, 2, 70.00, NOW() - INTERVAL '1 day', NOW() - INTERVAL '2 hours'),
(5, 26, 'La Mer Moisturizing Cream', 185.00, 1, 185.00, NOW() - INTERVAL '1 day', NOW() - INTERVAL '2 hours');

-- Cart 6 (User 6) - Previously checked out cart (inactive)
INSERT INTO cart_items (cart_id, product_id, product_name, price, quantity, total_price, created_at, updated_at) VALUES
(6, 1, 'MacBook Pro 16"', 2499.99, 1, 2499.99, NOW() - INTERVAL '5 days', NOW() - INTERVAL '4 days'),
(6, 4, 'Sony WH-1000XM5', 399.99, 1, 399.99, NOW() - INTERVAL '5 days', NOW() - INTERVAL '4 days');

-- Cart 7 (User 7) - Previously checked out cart (inactive)
INSERT INTO cart_items (cart_id, product_id, product_name, price, quantity, total_price, created_at, updated_at) VALUES
(7, 6, 'Nike Air Max 270', 150.00, 1, 150.00, NOW() - INTERVAL '3 days', NOW() - INTERVAL '2 days'),
(7, 7, 'Levi''s 501 Jeans', 89.99, 2, 179.98, NOW() - INTERVAL '3 days', NOW() - INTERVAL '2 days'),
(7, 8, 'Adidas Ultraboost 22', 180.00, 1, 180.00, NOW() - INTERVAL '3 days', NOW() - INTERVAL '2 days');

-- Cart 8 (User 8) - Previously checked out cart (inactive)
INSERT INTO cart_items (cart_id, product_id, product_name, price, quantity, total_price, created_at, updated_at) VALUES
(8, 11, 'Dyson V15 Detect', 649.99, 1, 649.99, NOW() - INTERVAL '1 week', NOW() - INTERVAL '6 days'),
(8, 15, 'Roomba i7+', 799.99, 1, 799.99, NOW() - INTERVAL '1 week', NOW() - INTERVAL '6 days');

-- Cart 9 (User 9) - Small cart with single item
INSERT INTO cart_items (cart_id, product_id, product_name, price, quantity, total_price, created_at, updated_at) VALUES
(9, 9, 'Uniqlo Heattech T-Shirt', 19.99, 5, 99.95, NOW() - INTERVAL '4 hours', NOW() - INTERVAL '1 hour');

-- Cart 10 (User 10) - High-value cart
INSERT INTO cart_items (cart_id, product_id, product_name, price, quantity, total_price, created_at, updated_at) VALUES
(10, 1, 'MacBook Pro 16"', 2499.99, 1, 2499.99, NOW() - INTERVAL '2 hours', NOW() - INTERVAL '30 minutes'),
(10, 2, 'iPhone 15 Pro', 999.99, 2, 1999.98, NOW() - INTERVAL '2 hours', NOW() - INTERVAL '30 minutes'),
(10, 5, 'iPad Air', 599.99, 1, 599.99, NOW() - INTERVAL '2 hours', NOW() - INTERVAL '30 minutes'),
(10, 4, 'Sony WH-1000XM5', 399.99, 1, 399.99, NOW() - INTERVAL '2 hours', NOW() - INTERVAL '30 minutes');

-- Now let's update the cart totals and item counts
UPDATE carts SET 
    total_amount = (
        SELECT COALESCE(SUM(total_price), 0) 
        FROM cart_items 
        WHERE cart_items.cart_id = carts.id
    ),
    item_count = (
        SELECT COALESCE(SUM(quantity), 0) 
        FROM cart_items 
        WHERE cart_items.cart_id = carts.id
    ),
    updated_at = NOW()
WHERE id IN (1, 2, 3, 4, 5, 6, 7, 8, 9, 10);

-- Verify the data was inserted correctly
SELECT 
    'Cart Summary' as info,
    COUNT(*) as total_carts,
    COUNT(CASE WHEN is_active = true THEN 1 END) as active_carts,
    COUNT(CASE WHEN is_active = false THEN 1 END) as inactive_carts
FROM carts;

-- Show cart details with totals
SELECT 
    c.id as cart_id,
    c.user_id,
    c.total_amount,
    c.item_count,
    c.is_active,
    COUNT(ci.id) as item_types,
    c.created_at,
    c.updated_at
FROM carts c
LEFT JOIN cart_items ci ON c.id = ci.cart_id
GROUP BY c.id, c.user_id, c.total_amount, c.item_count, c.is_active, c.created_at, c.updated_at
ORDER BY c.id;

-- Show sample cart items
SELECT 
    ci.id,
    ci.cart_id,
    ci.product_id,
    ci.product_name,
    ci.price,
    ci.quantity,
    ci.total_price,
    c.user_id,
    c.is_active as cart_active
FROM cart_items ci
JOIN carts c ON ci.cart_id = c.id
ORDER BY ci.cart_id, ci.id
LIMIT 20;

-- Show carts by user
SELECT 
    user_id,
    COUNT(*) as cart_count,
    COUNT(CASE WHEN is_active = true THEN 1 END) as active_cart_count,
    SUM(total_amount) as total_spent
FROM carts
GROUP BY user_id
ORDER BY user_id;

-- Show top products in carts
SELECT 
    product_name,
    SUM(quantity) as total_quantity,
    COUNT(DISTINCT cart_id) as carts_with_product,
    AVG(price) as avg_price
FROM cart_items ci
JOIN carts c ON ci.cart_id = c.id
WHERE c.is_active = true
GROUP BY product_name
ORDER BY total_quantity DESC
LIMIT 10;
