-- Question 1 📆
-- Show total payment amount for each payment date
-- Display top 5 latest payment dates in descending order
SELECT paymentDate, SUM(amount) AS totalAmount
FROM payments
GROUP BY paymentDate
ORDER BY paymentDate DESC
LIMIT 5;

-- Question 2 💳
-- Find average credit limit of each customer
SELECT customerName, country, AVG(creditLimit) AS averageCreditLimit
FROM customers
GROUP BY customerName, country;

-- Question 3 🛒
-- Find total price of products ordered
-- total price = quantityOrdered * priceEach
SELECT productCode, quantityOrdered, 
       (quantityOrdered * priceEach) AS totalPrice
FROM orderdetails
GROUP BY productCode, quantityOrdered, priceEach;

-- Question 4 🧾
-- Find highest payment amount for each check number
SELECT checkNumber, MAX(amount) AS highestAmount
FROM payments
GROUP BY checkNumber;
