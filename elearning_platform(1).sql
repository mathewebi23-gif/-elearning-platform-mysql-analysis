-- =====
-- E-Learning Platform Purchase Analysis
-- MySQL Script | DA Module-End Assignment 3
-- ======

-- 1. CREATE DATABASE & U
-- =====
CREATE DATABASE IF NOT EXISTS elearning_db;
USE elearning_db;

-- 2. CREATE TABLES
-- ======

-- Table: learners
CREATE TABLE IF NOT EXISTS learners (
    learner_id   INT          PRIMARY KEY AUTO_INCREMENT,
    full_name    VARCHAR(100) NOT NULL,
    country      VARCHAR(50)  NOT NULL
);

-- Table: courses
CREATE TABLE IF NOT EXISTS courses (
    course_id   INT            PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(150)   NOT NULL,
    category    VARCHAR(50)    NOT NULL,
    unit_price  DECIMAL(10,2)  NOT NULL
);

-- Table: purchases
CREATE TABLE IF NOT EXISTS purchases (
    purchase_id   INT  PRIMARY KEY AUTO_INCREMENT,
    learner_id    INT  NOT NULL,
    course_id     INT  NOT NULL,
    quantity      INT  NOT NULL DEFAULT 1,
    purchase_date DATE NOT NULL,
    CONSTRAINT fk_learner FOREIGN KEY (learner_id) REFERENCES learners(learner_id),
    CONSTRAINT fk_course  FOREIGN KEY (course_id)  REFERENCES courses(course_id)
);

-- 3. INSERT SAMPLE DATA
-- ====

-- Learners (5 records)
INSERT INTO learners (full_name, country) VALUES
    ('Arjun Mehta',    'India'),
    ('Sara Thompson',  'USA'),
    ('Liu Wei',        'China'),
    ('Amara Okonkwo',  'Nigeria'),
    ('Carlos Reyes',   'Mexico');

-- Courses (5 records across multiple categories)
INSERT INTO courses (course_name, category, unit_price) VALUES
    ('Python for Data Science',        'Data Science',    49.99),
    ('Web Development Bootcamp',       'Web Development', 59.99),
    ('Machine Learning A-Z',           'Data Science',    79.99),
    ('UI/UX Design Fundamentals',      'Design',          39.99),
    ('Digital Marketing Masterclass',  'Marketing',       44.99);

-- Purchases (8 records)
INSERT INTO purchases (learner_id, course_id, quantity, purchase_date) VALUES
    (1, 1, 2, '2024-01-10'),   -- Arjun buys Python x2
    (1, 3, 1, '2024-01-15'),   -- Arjun buys ML A-Z
    (2, 2, 1, '2024-02-05'),   -- Sara buys Web Dev
    (2, 4, 1, '2024-02-20'),   -- Sara buys UI/UX
    (3, 1, 1, '2024-03-01'),   -- Liu Wei buys Python
    (3, 5, 2, '2024-03-12'),   -- Liu Wei buys Digital Marketing x2
    (4, 3, 1, '2024-04-08'),   -- Amara buys ML A-Z
    (5, 2, 3, '2024-04-22');   -- Carlos buys Web Dev x3

-- 4. DATA EXPLORATION USING JOINS
-- ===

-- 4A. INNER JOIN: Learners who have made purchases with full details
SELECT
    l.learner_id                             AS learner_id,
    l.full_name                              AS learner_name,
    l.country                                AS country,
    c.course_name                            AS course_name,
    c.category                               AS category,
    p.quantity                               AS quantity,
    CONCAT('$', FORMAT(c.unit_price, 2))     AS unit_price,
    CONCAT('$', FORMAT(p.quantity * c.unit_price, 2)) AS total_amount,
    p.purchase_date                          AS purchase_date
FROM purchases p
INNER JOIN learners l ON p.learner_id = l.learner_id
INNER JOIN courses  c ON p.course_id  = c.course_id
ORDER BY l.full_name, p.purchase_date;

-- 4B. LEFT JOIN: All learners, including those with no purchases
SELECT
    l.learner_id                             AS learner_id,
    l.full_name                              AS learner_name,
    l.country                                AS country,
    COALESCE(c.course_name, 'No Purchase')   AS course_name,
    COALESCE(c.category,    'N/A')           AS category,
    COALESCE(p.quantity, 0)                  AS quantity,
    CONCAT('$', FORMAT(COALESCE(p.quantity * c.unit_price, 0), 2)) AS total_amount,
    p.purchase_date                          AS purchase_date
FROM learners l
LEFT JOIN purchases p ON l.learner_id = p.learner_id
LEFT JOIN courses   c ON p.course_id  = c.course_id
ORDER BY l.full_name;

-- 4C. RIGHT JOIN: All courses, including those never purchased
SELECT
    COALESCE(l.full_name, 'No Learner') AS learner_name,
    c.course_id                         AS course_id,
    c.course_name                       AS course_name,
    c.category                          AS category,
    COALESCE(p.quantity, 0)             AS quantity,
    CONCAT('$', FORMAT(c.unit_price, 2)) AS unit_price,
    p.purchase_date                     AS purchase_date
FROM purchases p
RIGHT JOIN courses  c ON p.course_id  = c.course_id
LEFT  JOIN learners l ON p.learner_id = l.learner_id
ORDER BY c.course_id;

-- ===
-- 5. ANALYTICAL QUERIES
-- ====

-- Q1: Each learner's total spending along with their country
SELECT
    l.full_name                                          AS learner_name,
    l.country                                            AS country,
    CONCAT('$', FORMAT(SUM(p.quantity * c.unit_price), 2)) AS total_spent
FROM purchases p
INNER JOIN learners l ON p.learner_id = l.learner_id
INNER JOIN courses  c ON p.course_id  = c.course_id
GROUP BY l.learner_id, l.full_name, l.country
ORDER BY SUM(p.quantity * c.unit_price) DESC;

-- Q2: Top 3 most purchased courses based on total quantity sold
SELECT
    c.course_name                 AS course_name,
    c.category                    AS category,
    SUM(p.quantity)               AS total_quantity_sold
FROM purchases p
INNER JOIN courses c ON p.course_id = c.course_id
GROUP BY c.course_id, c.course_name, c.category
ORDER BY total_quantity_sold DESC
LIMIT 3;

-- Q3: Each course category's total revenue and unique learner count
SELECT
    c.category                                               AS category,
    CONCAT('$', FORMAT(SUM(p.quantity * c.unit_price), 2))  AS total_revenue,
    COUNT(DISTINCT p.learner_id)                             AS unique_learners
FROM purchases p
INNER JOIN courses c ON p.course_id = c.course_id
GROUP BY c.category
ORDER BY SUM(p.quantity * c.unit_price) DESC;

-- Q4: Learners who purchased courses from more than one category
SELECT
    l.full_name                    AS learner_name,
    l.country                      AS country,
    COUNT(DISTINCT c.category)     AS categories_purchased
FROM purchases p
INNER JOIN learners l ON p.learner_id = l.learner_id
INNER JOIN courses  c ON p.course_id  = c.course_id
GROUP BY l.learner_id, l.full_name, l.country
HAVING COUNT(DISTINCT c.category) > 1
ORDER BY categories_purchased DESC;

-- Q5: Courses that have NOT been purchased at all
SELECT
    c.course_id   AS course_id,
    c.course_name AS course_name,
    c.category    AS category,
    CONCAT('$', FORMAT(c.unit_price, 2)) AS unit_price
FROM courses c
LEFT JOIN purchases p ON c.course_id = p.course_id
WHERE p.purchase_id IS NULL;

-- END--

