SELECT 
    c.country_name,
    COUNT(i.id) AS total_invoices,
    ROUND(AVG(i.total_price), 6) AS avg_invoice_amount
FROM country c
JOIN city ci ON ci.country_id = c.id
JOIN customer cu ON cu.city_id = ci.id
JOIN invoice i ON i.customer_id = cu.id
GROUP BY c.country_name
HAVING AVG(i.total_price) > (
    SELECT AVG(total_price) 
    FROM invoice
);
