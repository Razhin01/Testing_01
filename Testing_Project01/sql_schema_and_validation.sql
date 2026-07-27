-- 🏦 Schema and Data Validation Audit Script (schema_and_validation.sql)

-- Drop tables if they exist
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS users;

-- Create Users Table
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL,
    current_balance REAL NOT NULL
);

-- Create Transactions Table
CREATE TABLE transactions (
    transaction_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    amount REAL NOT NULL,
    transaction_type TEXT,
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(user_id) REFERENCES users(user_id)
);

-- Seed Sample Data (With intentional data integrity flaws for QA testing)
INSERT INTO users (username, current_balance) VALUES ('alice_qa', 5000.00);
INSERT INTO users (username, current_balance) VALUES ('bob_qa', -150.00); -- BUG: Negative balance
INSERT INTO users (username, current_balance) VALUES ('alice_qa', 5000.00); -- BUG: Duplicate record

INSERT INTO transactions (user_id, amount, transaction_type) VALUES (1, 200.00, 'deposit');
INSERT INTO transactions (user_id, amount, transaction_type) VALUES (99, 500.00, 'transfer'); -- BUG: Orphan record (No user 99)

-- =========================================================================
-- QA AUDIT QUERIES (Run these to find data integrity defects)
-- =========================================================================

-- Query 1: Detect duplicate account creation profiles
SELECT username, COUNT(*) as occurrence_count 
FROM users 
GROUP BY username 
HAVING COUNT(*) > 1;

-- Query 2: Catch accounts holding illegal negative balance states
SELECT * FROM users WHERE current_balance < 0;

-- Query 3: Identify orphan transaction logs lacking valid user profiles
SELECT t.* 
FROM transactions t 
LEFT JOIN users u ON t.user_id = u.user_id 
WHERE u.user_id IS NULL;
