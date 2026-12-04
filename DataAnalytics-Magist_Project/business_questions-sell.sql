USE magist;

# 2.2. In relation to the sellers:

# How many months of data are included in the magist database?
SELECT 
    COUNT(MONTH(order_purchase_timestamp))
FROM
    orders
GROUP BY YEAR(2017) , YEAR(2018);

# How many sellers are there? How many Tech sellers are there? What percentage of overall sellers are Tech sellers?
select count(seller_id) from sellers;

# What is the total amount earned by all sellers? What is the total amount earned by all Tech sellers?
SELECT 
    SUM(DISTINCT payment_value)
FROM
    order_payments;
    
SELECT 
    produc_id, SUM(DISTINCT payment_value),product_category_name
FROM
    order_payments as o
    left join products as p on  (product_category_name);    
    SELECT 
    o.product_id,
    COUNT(DISTINCT product_id) AS number_of_sale,
    p.product_category_name_english AS product_name
FROM
    order_items AS o
        LEFT JOIN
    product_category_name_translation AS p ON p.product_id = o.product_id
WHERE
    product_category_name_english LIKE '%computer%'
        OR product_category_name_english LIKE '%electronics%'
        OR product_category_name_english LIKE '%phone%'
        OR product_cateorder_itemsordersproductsgory_name_english LIKE '%tablet%'
        OR product_category_name_english LIKE '%audio%'
        OR product_category_name_english LIKE '%telephony%'
GROUP BY product_id;


# Can you work out the average monthly income of all sellers? Can you work out the average monthly income of Tech sellers?
select sum(payment_value) from orders as o left join order_payments as op using(order_id);
select month(order_approved_at) as month from orders like '%2018%' group by month order by;