CREATE SCHEMA session9_4;
USE session9_4;
CREATE TABLE customers (
customer_id INT AUTO_INCREMENT PRIMARY KEY,
customer_name VARCHAR (50) NOT NULL,
email VARCHAR (100) NOT NULL,
phone VARCHAR (15) NOT NULL,
address VARCHAR (255) NOT NULL
);

DELIMITER //
CREATE PROCEDURE insert_customer (IN n_customer_name VARCHAR (50), in_email VARCHAR (100) ,in_phone VARCHAR (15) ,in_address VARCHAR (100))
BEGIN 
INSERT INTO customers (customer_name ,email ,phone ,address)
VALUES (n_customer_name, in_email, in_phone, in_address );
SELECT 'Thêm mới khách hàng thành công !' AS message ; 
END //
DELIMITER ;
CALL insert_customer ('Nguyen Van A', 'nguyenvana@gmail.com', '0961115141' , 'Ha Noi');