CREATE TABLE sales (
                       sale_id SERIAL PRIMARY KEY,
                       customer_id INT NOT NULL,
                       amount NUMERIC(12,2) NOT NULL CHECK (amount >= 0),
                       sale_date DATE NOT NULL
);

INSERT INTO sales (customer_id, amount, sale_date)
VALUES
    (1, 500000, '2025-01-10'),
    (2, 700000, '2025-01-15'),
    (1, 300000, '2025-02-05'),
    (3, 900000, '2025-02-20'),
    (2, 1200000, '2025-03-01');


CREATE PROCEDURE calculate_total_sales(start_date DATE, end_date DATE, OUT total NUMERIC)
LANGUAGE plpgsql
AS
$$
BEGIN
    SELECT SUM(amount) INTO total
    FROM sales
    WHERE sale_date BETWEEN start_date AND end_date;
END;
$$;

DO
$$
    DECLARE total_sales NUMERIC;
    BEGIN
        CALL calculate_total_sales('2025-01-01', '2025-02-28', total_sales);
        RAISE NOTICE 'Total sales from January to February 2025: %', total_sales;
    END;
$$;