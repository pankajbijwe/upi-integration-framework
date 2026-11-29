CREATE TABLE merchants(
    id SERIAL PRIMARY KEY,
    merchant_id VARCHAR(100) UNIQUE,
    name VARCHAR(200),
    status VARCHAR(20)
);

CREATE TABLE transactions(
    id SERIAL PRIMARY KEY,
    txn_id VARCHAR(100),
    amount NUMERIC,
    status VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
