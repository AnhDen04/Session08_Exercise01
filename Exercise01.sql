CREATE TABLE order_detail (
    id SERIAL PRIMARY KEY,
    order_id INT,
    product_name VARCHAR(100),
    quantity INT,
    unit_price NUMERIC
);

INSERT INTO order_detail (order_id, product_name, quantity, unit_price)
VALUES (1, 'Bàn phím cơ', 2, 1000000.00),
       (1, 'Chuột không dây', 1, 500000.00),
       (2, 'Màn hình 24 inch', 1, 3000000.00),
       (2, 'Cáp HDMI', 2, 100000.00);

SELECT * FROM order_detail;

--Viết produce
CREATE OR REPLACE PROCEDURE calculate_order_total (
    order_id_input INT,
    OUT total NUMERIC
)
LANGUAGE plpgsql
AS
$$
BEGIN
    SELECT SUM(quantity * unit_price) "Tổng tiền" INTO total
    FROM order_detail
    WHERE order_id = order_id_input;

    IF total ISNULL THEN
        total := 0;
    end if;
end;
$$;

DO
$$
DECLARE
    v_tong_tien NUMERIC;
BEGIN
    CALL calculate_order_total(1,v_tong_tien);

    RAISE NOTICE 'Tổng giá trị của đơn hàng là: % VND', v_tong_tien;
end;
$$;