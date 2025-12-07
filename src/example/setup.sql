-- Create products table
CREATE TABLE IF NOT EXISTS products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    quantity INT NOT NULL DEFAULT 0
);

-- Insert 100 random rows into products table
INSERT INTO products (name, quantity)
SELECT
    'Product ' || generate_series,
    floor(random() * 1000)::int
FROM generate_series(1, 100);
