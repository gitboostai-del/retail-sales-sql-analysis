-- ============================================================
-- Retail Sales Database: Schema and Sample Data
-- Compatible with SQLite, PostgreSQL, and MySQL (standard SQL)
-- ============================================================

-- Drop tables if they exist (for re-running cleanly)
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

-- ============================================================
-- TABLE: customers
-- ============================================================
CREATE TABLE customers (
    customer_id  INTEGER PRIMARY KEY,
    name         TEXT    NOT NULL,
    city         TEXT    NOT NULL,
    segment      TEXT    NOT NULL  -- 'Consumer', 'Corporate', 'Home Office'
);

-- ============================================================
-- TABLE: products
-- ============================================================
CREATE TABLE products (
    product_id   INTEGER PRIMARY KEY,
    name         TEXT    NOT NULL,
    category     TEXT    NOT NULL,  -- 'Electronics', 'Furniture', 'Office Supplies', 'Clothing'
    unit_price   REAL    NOT NULL
);

-- ============================================================
-- TABLE: orders
-- ============================================================
CREATE TABLE orders (
    order_id     INTEGER PRIMARY KEY,
    customer_id  INTEGER NOT NULL,
    order_date   TEXT    NOT NULL,  -- stored as 'YYYY-MM-DD'
    status       TEXT    NOT NULL,  -- 'Completed', 'Pending', 'Cancelled'
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ============================================================
-- TABLE: order_items
-- ============================================================
CREATE TABLE order_items (
    item_id      INTEGER PRIMARY KEY,
    order_id     INTEGER NOT NULL,
    product_id   INTEGER NOT NULL,
    quantity     INTEGER NOT NULL,
    unit_price   REAL    NOT NULL,  -- price at time of purchase
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ============================================================
-- SAMPLE DATA: customers (30 rows)
-- ============================================================
INSERT INTO customers VALUES
(1,  'Alice Martin',    'New York',    'Consumer'),
(2,  'Bob Chen',        'Los Angeles', 'Corporate'),
(3,  'Carol Davis',     'Chicago',     'Home Office'),
(4,  'David Kim',       'Houston',     'Consumer'),
(5,  'Eva Lopez',       'Phoenix',     'Corporate'),
(6,  'Frank Brown',     'Philadelphia','Consumer'),
(7,  'Grace Wilson',    'San Antonio', 'Home Office'),
(8,  'Henry Taylor',    'San Diego',   'Corporate'),
(9,  'Irene Anderson',  'Dallas',      'Consumer'),
(10, 'James Thomas',    'San Jose',    'Consumer'),
(11, 'Karen Jackson',   'Austin',      'Corporate'),
(12, 'Leo White',       'Jacksonville','Home Office'),
(13, 'Mia Harris',      'Fort Worth',  'Consumer'),
(14, 'Noah Martin',     'Columbus',    'Corporate'),
(15, 'Olivia Garcia',   'Charlotte',   'Consumer'),
(16, 'Paul Martinez',   'Indianapolis','Home Office'),
(17, 'Quinn Robinson',  'San Francisco','Corporate'),
(18, 'Rachel Clark',    'Seattle',     'Consumer'),
(19, 'Steve Lewis',     'Denver',      'Corporate'),
(20, 'Tina Lee',        'Nashville',   'Consumer'),
(21, 'Uma Walker',      'Oklahoma City','Home Office'),
(22, 'Victor Hall',     'El Paso',     'Consumer'),
(23, 'Wendy Allen',     'Boston',      'Corporate'),
(24, 'Xavier Young',    'Portland',    'Consumer'),
(25, 'Yara Hernandez',  'Las Vegas',   'Home Office'),
(26, 'Zoe King',        'Memphis',     'Consumer'),
(27, 'Aaron Wright',    'Louisville',  'Corporate'),
(28, 'Beth Scott',      'Baltimore',   'Consumer'),
(29, 'Carl Green',      'Milwaukee',   'Home Office'),
(30, 'Diana Adams',     'Albuquerque', 'Consumer');

-- ============================================================
-- SAMPLE DATA: products (20 rows)
-- ============================================================
INSERT INTO products VALUES
(1,  'Laptop Pro 15',       'Electronics',    1299.99),
(2,  'Wireless Mouse',      'Electronics',      29.99),
(3,  'USB-C Hub',           'Electronics',      49.99),
(4,  'Mechanical Keyboard', 'Electronics',      89.99),
(5,  'Monitor 27"',         'Electronics',     349.99),
(6,  'Standing Desk',       'Furniture',       499.99),
(7,  'Ergonomic Chair',     'Furniture',       299.99),
(8,  'Bookshelf',           'Furniture',       149.99),
(9,  'Filing Cabinet',      'Furniture',       199.99),
(10, 'Desk Lamp',           'Furniture',        39.99),
(11, 'Ballpoint Pens (12)', 'Office Supplies',   8.99),
(12, 'Sticky Notes Pack',   'Office Supplies',   5.99),
(13, 'Stapler',             'Office Supplies',  12.99),
(14, 'Printer Paper (500)', 'Office Supplies',  11.99),
(15, 'Whiteboard',          'Office Supplies',  79.99),
(16, 'Winter Jacket',       'Clothing',         89.99),
(17, 'Running Shoes',       'Clothing',         74.99),
(18, 'Business Casual Shirt','Clothing',        44.99),
(19, 'Denim Jeans',         'Clothing',         59.99),
(20, 'Canvas Tote Bag',     'Clothing',         24.99);

-- ============================================================
-- SAMPLE DATA: orders (50 rows)
-- ============================================================
INSERT INTO orders VALUES
(1,  3,  '2023-01-05', 'Completed'),
(2,  7,  '2023-01-12', 'Completed'),
(3,  12, '2023-01-18', 'Completed'),
(4,  1,  '2023-01-22', 'Completed'),
(5,  15, '2023-02-03', 'Completed'),
(6,  22, '2023-02-08', 'Cancelled'),
(7,  8,  '2023-02-14', 'Completed'),
(8,  5,  '2023-02-19', 'Completed'),
(9,  17, '2023-02-25', 'Pending'),
(10, 2,  '2023-03-02', 'Completed'),
(11, 19, '2023-03-07', 'Completed'),
(12, 11, '2023-03-15', 'Completed'),
(13, 4,  '2023-03-21', 'Completed'),
(14, 26, '2023-03-28', 'Cancelled'),
(15, 9,  '2023-04-04', 'Completed'),
(16, 1,  '2023-04-10', 'Completed'),
(17, 23, '2023-04-16', 'Completed'),
(18, 14, '2023-04-22', 'Completed'),
(19, 6,  '2023-04-29', 'Completed'),
(20, 30, '2023-05-05', 'Completed'),
(21, 18, '2023-05-11', 'Completed'),
(22, 10, '2023-05-17', 'Completed'),
(23, 25, '2023-05-23', 'Pending'),
(24, 3,  '2023-05-30', 'Completed'),
(25, 16, '2023-06-06', 'Completed'),
(26, 27, '2023-06-12', 'Completed'),
(27, 7,  '2023-06-18', 'Completed'),
(28, 20, '2023-06-24', 'Completed'),
(29, 13, '2023-07-01', 'Completed'),
(30, 2,  '2023-07-08', 'Completed'),
(31, 29, '2023-07-14', 'Completed'),
(32, 11, '2023-07-20', 'Cancelled'),
(33, 5,  '2023-07-26', 'Completed'),
(34, 24, '2023-08-02', 'Completed'),
(35, 17, '2023-08-09', 'Completed'),
(36, 1,  '2023-08-15', 'Completed'),
(37, 8,  '2023-08-21', 'Completed'),
(38, 28, '2023-08-27', 'Completed'),
(39, 19, '2023-09-03', 'Completed'),
(40, 4,  '2023-09-10', 'Completed'),
(41, 21, '2023-09-17', 'Completed'),
(42, 15, '2023-09-24', 'Completed'),
(43, 6,  '2023-10-01', 'Completed'),
(44, 22, '2023-10-08', 'Completed'),
(45, 30, '2023-10-15', 'Completed'),
(46, 12, '2023-10-22', 'Completed'),
(47, 9,  '2023-11-01', 'Completed'),
(48, 23, '2023-11-10', 'Completed'),
(49, 14, '2023-11-20', 'Completed'),
(50, 1,  '2023-12-05', 'Completed');

-- ============================================================
-- SAMPLE DATA: order_items (100 rows)
-- ============================================================
INSERT INTO order_items VALUES
(1,   1,  1,  1, 1299.99),
(2,   1,  2,  2,   29.99),
(3,   2,  6,  1,  499.99),
(4,   2,  10, 2,   39.99),
(5,   3,  11, 5,    8.99),
(6,   3,  12, 3,    5.99),
(7,   3,  14, 2,   11.99),
(8,   4,  5,  1,  349.99),
(9,   4,  3,  1,   49.99),
(10,  5,  7,  1,  299.99),
(11,  5,  10, 1,   39.99),
(12,  6,  16, 1,   89.99),
(13,  7,  1,  1, 1299.99),
(14,  7,  4,  1,   89.99),
(15,  8,  6,  1,  499.99),
(16,  8,  7,  2,  299.99),
(17,  9,  3,  2,   49.99),
(18,  9,  2,  1,   29.99),
(19,  10, 1,  2, 1299.99),
(20,  10, 5,  1,  349.99),
(21,  11, 15, 1,   79.99),
(22,  11, 13, 2,   12.99),
(23,  12, 17, 1,   74.99),
(24,  12, 18, 2,   44.99),
(25,  13, 4,  1,   89.99),
(26,  13, 2,  3,   29.99),
(27,  14, 19, 2,   59.99),
(28,  15, 8,  1,  149.99),
(29,  15, 9,  1,  199.99),
(30,  16, 5,  2,  349.99),
(31,  16, 3,  1,