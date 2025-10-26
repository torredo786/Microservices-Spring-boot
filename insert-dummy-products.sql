-- Dummy data for products table
-- Run this script in PostgreSQL to insert sample products
-- This script creates diverse product data for testing the /api/products endpoint

INSERT INTO products (name, description, price, stock, category, brand, sku, image_url, is_active, created_at, updated_at) VALUES

-- Electronics Category
('MacBook Pro 16"', 'Apple MacBook Pro with M3 chip, 16GB RAM, 512GB SSD', 2499.99, 25, 'Electronics', 'Apple', 'MBP-16-M3-001', 'https://example.com/macbook-pro.jpg', true, NOW(), NOW()),
('iPhone 15 Pro', 'Latest iPhone with titanium design and A17 Pro chip', 999.99, 50, 'Electronics', 'Apple', 'IPHONE-15-PRO-001', 'https://example.com/iphone15.jpg', true, NOW(), NOW()),
('Samsung Galaxy S24', 'Android flagship with AI-powered camera system', 799.99, 40, 'Electronics', 'Samsung', 'GALAXY-S24-001', 'https://example.com/galaxy-s24.jpg', true, NOW(), NOW()),
('Sony WH-1000XM5', 'Premium noise-canceling wireless headphones', 399.99, 30, 'Electronics', 'Sony', 'SONY-WH1000XM5-001', 'https://example.com/sony-headphones.jpg', true, NOW(), NOW()),
('iPad Air', 'Apple iPad Air with M2 chip and Liquid Retina display', 599.99, 35, 'Electronics', 'Apple', 'IPAD-AIR-M2-001', 'https://example.com/ipad-air.jpg', true, NOW(), NOW()),

-- Clothing Category
('Nike Air Max 270', 'Comfortable running shoes with Air Max technology', 150.00, 100, 'Clothing', 'Nike', 'NIKE-AIRMAX-270-001', 'https://example.com/nike-airmax.jpg', true, NOW(), NOW()),
('Levi''s 501 Jeans', 'Classic straight-fit denim jeans', 89.99, 75, 'Clothing', 'Levi''s', 'LEVIS-501-001', 'https://example.com/levis-jeans.jpg', true, NOW(), NOW()),
('Adidas Ultraboost 22', 'High-performance running shoes with Boost technology', 180.00, 60, 'Clothing', 'Adidas', 'ADIDAS-ULTRA-001', 'https://example.com/adidas-ultra.jpg', true, NOW(), NOW()),
('Uniqlo Heattech T-Shirt', 'Moisture-wicking thermal t-shirt', 19.99, 200, 'Clothing', 'Uniqlo', 'UNIQLO-HEAT-001', 'https://example.com/uniqlo-shirt.jpg', true, NOW(), NOW()),
('Patagonia Fleece Jacket', 'Sustainable fleece jacket made from recycled materials', 129.99, 45, 'Clothing', 'Patagonia', 'PATAGONIA-FLEECE-001', 'https://example.com/patagonia-jacket.jpg', true, NOW(), NOW()),

-- Home & Garden Category
('Dyson V15 Detect', 'Cordless vacuum with laser dust detection', 649.99, 20, 'Home & Garden', 'Dyson', 'DYSON-V15-001', 'https://example.com/dyson-vacuum.jpg', true, NOW(), NOW()),
('Instant Pot Duo', '7-in-1 electric pressure cooker', 99.99, 50, 'Home & Garden', 'Instant Pot', 'INSTANT-POT-DUO-001', 'https://example.com/instant-pot.jpg', true, NOW(), NOW()),
('Philips Hue Starter Kit', 'Smart lighting system with color-changing bulbs', 199.99, 30, 'Home & Garden', 'Philips', 'PHILIPS-HUE-001', 'https://example.com/philips-hue.jpg', true, NOW(), NOW()),
('KitchenAid Stand Mixer', 'Professional-grade stand mixer in red', 329.99, 15, 'Home & Garden', 'KitchenAid', 'KITCHENAID-MIXER-001', 'https://example.com/kitchenaid-mixer.jpg', true, NOW(), NOW()),
('Roomba i7+', 'Self-emptying robot vacuum with smart mapping', 799.99, 25, 'Home & Garden', 'iRobot', 'ROOMBA-I7-001', 'https://example.com/roomba.jpg', true, NOW(), NOW()),

-- Books Category
('The Psychology of Money', 'Timeless lessons on wealth, greed, and happiness', 16.99, 100, 'Books', 'Harriman House', 'BOOK-PSYCH-MONEY-001', 'https://example.com/psychology-money.jpg', true, NOW(), NOW()),
('Atomic Habits', 'An Easy & Proven Way to Build Good Habits', 18.99, 80, 'Books', 'Avery', 'BOOK-ATOMIC-HABITS-001', 'https://example.com/atomic-habits.jpg', true, NOW(), NOW()),
('Clean Code', 'A Handbook of Agile Software Craftsmanship', 45.99, 60, 'Books', 'Prentice Hall', 'BOOK-CLEAN-CODE-001', 'https://example.com/clean-code.jpg', true, NOW(), NOW()),
('Sapiens', 'A Brief History of Humankind', 19.99, 70, 'Books', 'Harper', 'BOOK-SAPIENS-001', 'https://example.com/sapiens.jpg', true, NOW(), NOW()),
('The Lean Startup', 'How Today''s Entrepreneurs Use Continuous Innovation', 17.99, 55, 'Books', 'Crown Business', 'BOOK-LEAN-STARTUP-001', 'https://example.com/lean-startup.jpg', true, NOW(), NOW()),

-- Sports & Outdoors Category
('Yeti Rambler Bottle', 'Insulated stainless steel water bottle', 35.00, 120, 'Sports & Outdoors', 'Yeti', 'YETI-RAMBLER-001', 'https://example.com/yeti-bottle.jpg', true, NOW(), NOW()),
('Coleman Sundome Tent', '4-person dome tent for camping', 89.99, 40, 'Sports & Outdoors', 'Coleman', 'COLEMAN-TENT-001', 'https://example.com/coleman-tent.jpg', true, NOW(), NOW()),
('Peloton Bike', 'Interactive fitness bike with live classes', 1495.00, 10, 'Sports & Outdoors', 'Peloton', 'PELOTON-BIKE-001', 'https://example.com/peloton-bike.jpg', true, NOW(), NOW()),
('Hydro Flask Water Bottle', 'Double-wall vacuum insulated bottle', 32.99, 90, 'Sports & Outdoors', 'Hydro Flask', 'HYDRO-FLASK-001', 'https://example.com/hydro-flask.jpg', true, NOW(), NOW()),
('REI Co-op Backpack', 'Lightweight hiking backpack 40L', 129.99, 35, 'Sports & Outdoors', 'REI Co-op', 'REI-BACKPACK-001', 'https://example.com/rei-backpack.jpg', true, NOW(), NOW()),

-- Beauty & Personal Care Category
('La Mer Moisturizing Cream', 'Luxury face moisturizer with sea kelp', 185.00, 20, 'Beauty & Personal Care', 'La Mer', 'LAMER-CREAM-001', 'https://example.com/la-mer-cream.jpg', true, NOW(), NOW()),
('Dyson Supersonic Hair Dryer', 'Professional hair dryer with intelligent heat control', 429.99, 15, 'Beauty & Personal Care', 'Dyson', 'DYSON-HAIRDRYER-001', 'https://example.com/dyson-hairdryer.jpg', true, NOW(), NOW()),
('The Ordinary Niacinamide', '10% Niacinamide + 1% Zinc serum', 7.20, 200, 'Beauty & Personal Care', 'The Ordinary', 'ORDINARY-NIACIN-001', 'https://example.com/ordinary-serum.jpg', true, NOW(), NOW()),
('Olaplex Hair Perfector', 'No. 3 Hair Perfector treatment', 28.00, 80, 'Beauty & Personal Care', 'Olaplex', 'OLAPLEX-PERFECTOR-001', 'https://example.com/olaplex-treatment.jpg', true, NOW(), NOW()),
('Glossier Boy Brow', 'Eyebrow gel with natural finish', 16.00, 150, 'Beauty & Personal Care', 'Glossier', 'GLOSSIER-BOYBROW-001', 'https://example.com/glossier-brow.jpg', true, NOW(), NOW()),

-- Automotive Category
('Michelin Pilot Sport 4S', 'High-performance summer tires', 189.99, 50, 'Automotive', 'Michelin', 'MICHELIN-PS4S-001', 'https://example.com/michelin-tires.jpg', true, NOW(), NOW()),
('Bosch Icon Wiper Blades', 'Premium windshield wiper blades', 24.99, 100, 'Automotive', 'Bosch', 'BOSCH-ICON-001', 'https://example.com/bosch-wipers.jpg', true, NOW(), NOW()),
('Mobil 1 Synthetic Oil', '5W-30 full synthetic motor oil', 8.99, 200, 'Automotive', 'Mobil', 'MOBIL-1-OIL-001', 'https://example.com/mobil-oil.jpg', true, NOW(), NOW()),
('K&N Air Filter', 'High-flow air filter for better performance', 45.99, 75, 'Automotive', 'K&N', 'KN-AIRFILTER-001', 'https://example.com/kn-filter.jpg', true, NOW(), NOW()),
('WeatherTech Floor Mats', 'Custom-fit all-weather floor mats', 129.99, 40, 'Automotive', 'WeatherTech', 'WEATHERTECH-MATS-001', 'https://example.com/weathertech-mats.jpg', true, NOW(), NOW()),

-- Some products with low stock for testing
('Limited Edition Sneakers', 'Exclusive designer sneakers', 299.99, 2, 'Clothing', 'Nike', 'NIKE-LIMITED-001', 'https://example.com/limited-sneakers.jpg', true, NOW(), NOW()),
('Rare Collectible Book', 'First edition signed book', 199.99, 1, 'Books', 'Various', 'BOOK-RARE-001', 'https://example.com/rare-book.jpg', true, NOW(), NOW()),
('Out of Stock Item', 'This item is currently unavailable', 49.99, 0, 'Electronics', 'Generic', 'OUT-OF-STOCK-001', 'https://example.com/out-of-stock.jpg', true, NOW(), NOW()),

-- Some inactive products for testing
('Discontinued Product', 'This product is no longer available', 29.99, 0, 'Electronics', 'OldBrand', 'DISCONTINUED-001', 'https://example.com/discontinued.jpg', false, NOW(), NOW()),
('Old Model Phone', 'Previous generation smartphone', 199.99, 5, 'Electronics', 'OldPhone', 'OLD-PHONE-001', 'https://example.com/old-phone.jpg', false, NOW(), NOW());

-- Verify the data was inserted
SELECT COUNT(*) as total_products FROM products;
SELECT COUNT(*) as active_products FROM products WHERE is_active = true;
SELECT COUNT(*) as in_stock_products FROM products WHERE stock > 0;

-- Show products by category
SELECT category, COUNT(*) as product_count FROM products GROUP BY category ORDER BY product_count DESC;

-- Show products by brand
SELECT brand, COUNT(*) as product_count FROM products GROUP BY brand ORDER BY product_count DESC;

-- Show sample products
SELECT id, name, price, stock, category, brand, sku, is_active FROM products ORDER BY id LIMIT 10;
