----CREATING THE VIEWS ---

-----CREATE A VIEW FOR USEID,TOTAL AMOUNT AND ORDER STATUS TOTAL AMOUNT MORE THAN 5000
CREATE VIEW details AS 
SELECT userID, total_amount,order_status
FROM ORDERS
WHERE total_amount>5000

SELECT*FROM details

----CREATE A VIEW FOR WHOSE USERNAME HAS 4 LETTERS 
CREATE VIEW user_info AS
SELECT username,email
FROM USERS
WHERE username like '____'

SELECT*FROM user_info

----CREATE A VIEW OF ORDER INFO WITH MULTIPLE TABLES
CREATE VIEW order_info AS
SELECT O.orderID, U.username,U.shipping_address,O.order_status
FROM USERS U, ORDERS O
WHERE U.userID=O.userID

SELECT*FROM  order_info


CREATE VIEW items_info AS
SELECT O.order_item_ID,O.quantity,P.product_name,P.price
FROM PRODUCTS P,ORDER_ITEMS O
WHERE P.productID=O.productID 
AND price>5000

SELECT *FROM items_info

---SQL QUERY TO CREATE THE VIEW AND THEN DROP THE VIEW
CREATE VIEW less_price AS
SELECT * FROM PRODUCTS
WHERE price<5000

SELECT *FROM less_price
DROP VIEW less_price

----CREATE A VIEW TO SHOW THE TOTAL REVENUE WITH PRICE AND UNITPRICE
CREATE VIEW Total_Revenue_info AS
SELECT userId,product_name,price,unit_price,total_amount
FROM ORDER_ITEMS I
JOIN PRODUCTS P
ON P.productID=I.productID
JOIN ORDERS O
ON O.orderId=I.orderId

SELECT*FROM Total_Revenue_info

----CREATE A VIEW TO SHOW THE STOCK PENDING LESS THAN 50
CREATE VIEW stock_remaining AS
SELECT* FROM PRODUCTS
WHERE stock_quantity<50

SELECT*FROM stock_remaining

----WITH CHECK OPTION
CREATE VIEW product_info AS
SELECT*FROM PRODUCTS WHERE product_name='MOBILE'
With check option
INSERT INTO product_info
VALUES (3230,'BASKET BALL',6530,21)

select*from product_info


