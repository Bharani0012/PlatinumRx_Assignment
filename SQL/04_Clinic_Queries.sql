--Question.1: Find the revenue we got from each sales channel in a given year
SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE EXTRACT(YEAR FROM datetime) = 2021
GROUP BY sales_channel;

--Question.2:  Find top 10 the most valuable customers for a given year 
SELECT 
    cs.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM clinic_sales cs
JOIN customer c ON c.uid = cs.uid
WHERE EXTRACT(YEAR FROM cs.datetime) = 2021
GROUP BY cs.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;


--Question.3: Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given year

WITH rev AS (
    SELECT 
        DATE_TRUNC('month', datetime) AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE EXTRACT(YEAR FROM datetime) = 2021
    GROUP BY month
),
exp AS (
    SELECT 
        DATE_TRUNC('month', datetime) AS month,
        SUM(amount) AS expenses
    FROM expenses
    WHERE EXTRACT(YEAR FROM datetime) = 2021
    GROUP BY month
)
SELECT 
    r.month,
    r.revenue,
    e.expenses,
    (r.revenue - e.expenses) AS profit,
    CASE 
        WHEN r.revenue - e.expenses >= 0 THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM rev r
LEFT JOIN exp e ON r.month = e.month
ORDER BY r.month;


--Question.4: For each city find the most profitable clinic for a given month
WITH rev AS (
    SELECT 
        cid,
        DATE_TRUNC('month', datetime) AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE EXTRACT(YEAR FROM datetime) = 2021
    GROUP BY cid, month
),
exp AS (
    SELECT 
        cid,
        DATE_TRUNC('month', datetime) AS month,
        SUM(amount) AS expenses
    FROM expenses
    WHERE EXTRACT(YEAR FROM datetime) = 2021
    GROUP BY cid, month
),
profit AS (
    SELECT 
        r.cid,
        r.month,
        (r.revenue - COALESCE(e.expenses,0)) AS profit
    FROM rev r
    LEFT JOIN exp e ON r.cid = e.cid AND r.month = e.month
)
SELECT 
    p.city,
    p.cid,
    p.month,
    p.profit
FROM (
    SELECT 
        pr.*,
        c.city,
        RANK() OVER (PARTITION BY c.city, pr.month ORDER BY pr.profit DESC) AS rn
    FROM profit pr
    JOIN clinics c ON c.cid = pr.cid
) p
WHERE p.rn = 1
ORDER BY p.city, p.month;

--Question.5:For each state find the second least profitable clinic for a given month

WITH rev AS (
    SELECT 
        cid,
        DATE_TRUNC('month', datetime) AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE EXTRACT(YEAR FROM datetime) = 2021
    GROUP BY cid, month
),
exp AS (
    SELECT 
        cid,
        DATE_TRUNC('month', datetime) AS month,
        SUM(amount) AS expenses
    FROM expenses
    WHERE EXTRACT(YEAR FROM datetime) = 2021
    GROUP BY cid, month
),
profit AS (
    SELECT 
        r.cid,
        r.month,
        (r.revenue - COALESCE(e.expenses,0)) AS profit
    FROM rev r
    LEFT JOIN exp e ON r.cid = e.cid AND r.month = e.month
)
SELECT 
    state,
    cid,
    month,
    profit
FROM (
    SELECT 
        pr.*,
        c.state,
        DENSE_RANK() OVER (PARTITION BY c.state, pr.month ORDER BY pr.profit ASC) AS rn
    FROM profit pr
    JOIN clinics c ON c.cid = pr.cid
) sub
WHERE rn = 2
ORDER BY state, month;
