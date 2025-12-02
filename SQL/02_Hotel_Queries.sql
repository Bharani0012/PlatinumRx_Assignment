--Question.1: For every user in the system, get the user_id and last booked room_no 

SELECT u.user_id,
       u.name,
       b.room_no
FROM users u
LEFT JOIN bookings b 
    ON b.user_id = u.user_id
   AND b.booking_date = (
        SELECT MAX(b2.booking_date)
        FROM bookings b2
        WHERE b2.user_id = u.user_id
   );

--Question.2: Get booking_id and total billing amount of every booking created in November, 2021 
SELECT 
    b.booking_id,
    SUM(i.item_rate * bc.item_quantity) AS total_amount
FROM bookings b
JOIN booking_commercials bc ON bc.booking_id = b.booking_id
JOIN items i ON i.item_id = bc.item_id
WHERE DATE(b.booking_date) BETWEEN '2021-11-01' AND '2021-11-30'
GROUP BY b.booking_id;


--Question.3: Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000
SELECT 
    bc.bill_id,
    SUM(i.item_rate * bc.item_quantity) AS bill_amount
FROM booking_commercials bc
JOIN items i ON i.item_id = bc.item_id
WHERE DATE(bc.bill_date) BETWEEN '2021-10-01' AND '2021-10-31'
GROUP BY bc.bill_id
HAVING SUM(i.item_rate * bc.item_quantity) > 1000;


--Question.4: Determine the most ordered and least ordered item of each month of year 2021

WITH monthly_totals AS (
    SELECT 
        DATE_TRUNC('month', bc.bill_date) AS month,
        bc.item_id,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    WHERE EXTRACT(YEAR FROM bc.bill_date) = 2021
    GROUP BY month, bc.item_id
),
ranked AS (
    SELECT 
        month,
        item_id,
        total_qty,
        RANK() OVER (PARTITION BY month ORDER BY total_qty DESC) AS rank_most,
        RANK() OVER (PARTITION BY month ORDER BY total_qty ASC) AS rank_least
    FROM monthly_totals
)
SELECT 
    month,
    item_id,
    total_qty,
    CASE 
        WHEN rank_most = 1 THEN 'Most Ordered'
        WHEN rank_least = 1 THEN 'Least Ordered'
    END AS status
FROM ranked
WHERE rank_most = 1 OR rank_least = 1
ORDER BY month;


--Question.5: Find the customers with the second highest bill value of each month of year 2021
WITH bill_totals AS (
    SELECT 
        DATE_TRUNC('month', bc.bill_date) AS month,
        b.user_id,
        bc.bill_id,
        SUM(i.item_rate * bc.item_quantity) AS total_bill
    FROM booking_commercials bc
    JOIN bookings b ON b.booking_id = bc.booking_id
    JOIN items i ON i.item_id = bc.item_id
    WHERE EXTRACT(YEAR FROM bc.bill_date) = 2021
    GROUP BY month, b.user_id, bc.bill_id
),
ranked AS (
    SELECT 
        month,
        user_id,
        bill_id,
        total_bill,
        DENSE_RANK() OVER (PARTITION BY month ORDER BY total_bill DESC) AS bill_rank
    FROM bill_totals
)
SELECT month, user_id, bill_id, total_bill
FROM ranked
WHERE bill_rank = 2
ORDER BY month;
