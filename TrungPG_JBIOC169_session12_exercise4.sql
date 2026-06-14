CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    stock INT,
    price NUMERIC
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    quantity INT,
    total_amount NUMERIC
);


INSERT INTO products (name, stock, price) VALUES
('Laptop ASUS ROG', 10, 1500.00),  -- Sản phẩm có ID là 1, giá 1500
('Bàn phím cơ AKKO', 50, 80.00);    -- Sản phẩm có ID là 2, giá 80

CREATE OR REPLACE FUNCTION calculate_total_amount()
RETURNS TRIGGER AS $$
DECLARE
    v_price NUMERIC;
BEGIN
    SELECT price INTO v_price FROM products
    WHERE product_id = NEW.product_id;

    NEW.total_amount := v_price * NEW.quantity;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_calculate_total_amount
BEFORE INSERT ON orders
FOR EACH ROW
EXECUTE FUNCTION calculate_total_amount();

INSERT INTO orders (product_id, quantity) VALUES (1, 5);
INSERT INTO orders (product_id, quantity) VALUES (2, 10);
INSERT INTO orders (product_id, quantity) VALUES (1, 10);
INSERT INTO orders (product_id, quantity) VALUES (2, 5);

SELECT * FROM orders;
