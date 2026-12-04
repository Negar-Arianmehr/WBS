## 2.1. In relation to the products:
USE magist;

# What categories of tech products does Magist have?
/*
=========================================================================================
# What categories of tech products does Magist have?

Apple product type	   Possible Magist category
MacBook, iMac	             computers
Computer accessories	     computers_accessories
iPhone	                     telephony
iPad	                     tablets_printing_image
Apple Watch	                 watches_gifts
AirPods	a                    udio
Apple TV / gaming devices	 productselectronics
NOt                          pc_gamer
*/
SELECT 
    product_category_name,
    product_category_name_english AS product_name
FROM
    product_category_name_translation
WHERE
    product_name LIKE '%computer%'
        OR product_name LIKE '%electronics%'
        OR product_name LIKE '%phone%'
        OR product_name LIKE '%tablet%'
        OR product_name LIKE '%audio%'
        OR product_name LIKE '%telephony%'
        OR product_name LIKE '%tablets_printing_image%'
        OR product_name LIKE '%pc_gamer%'
        -- OR product_name LIKE '%watches_gifts%'
        ;

/*
=========================================================================================
How many products of these tech categories have been sold 
(within the time window of the database snapshot)? 
What percentage does that represent from the overall number of products sold?
*/
SELECT 
    COUNT(DISTINCT product_id) AS number_tech_products_sold
FROM
    order_items AS oi
        INNER JOIN
    products AS p USING (product_id)
        INNER JOIN
    product_category_name_translation AS pnt USING (product_category_name)
WHERE
    pnt.product_category_name_english IN ('computers' , 'computers_accessories',
        'pc_gamer',
        'telephony',
        'tablets_printing_image',
        'audio',
        'electronics'); -- 'watches_gifts',
         
                
# percentage = (tech items sold / all items sold) * 100
SELECT 
    (SELECT 
            COUNT(DISTINCT product_id) AS tech_products_sold
        FROM
            order_items AS oi
                INNER JOIN
            products AS p USING (product_id)
                INNER JOIN
            product_category_name_translation AS pnt USING (product_category_name)
        WHERE
            pnt.product_category_name_english IN ('computers' , 'computers_accessories',
                'pc_gamer',
                'telephony',
                'tablets_printing_image',
                'audio',
                'electronics')) / (SELECT -- 'watches_gifts'
            COUNT(DISTINCT product_id)
        FROM
            order_items) * 100 AS percentage_tech_products_sold;

/*
=========================================================================================
What’s the average price of the products being sold?

First query: Average price of all products sold.
Second query: Average price of products in selected tech categories only.
*/

SELECT 
    round(AVG(price), 2)
FROM
    order_items AS average_price;

-- average price of the tech products being sold?
SELECT 
    AVG(price) AS average_price
FROM
    order_items AS oi
        INNER JOIN
    products AS p USING (product_id)
        INNER JOIN
    product_category_name_translation AS pnt USING (product_category_name)
WHERE
    pnt.product_category_name_english IN ('computers' , 'computers_accessories',
        'pc_gamer',
        'telephony',
        'tablets_printing_image',
        'audio',
        'electronics');-- 'watches_gifts'
        
/*
=========================================================================================
Are expensive tech products popular? *
*/

select price,
case when price > 1000 then 'Expensive'
when price > 100 then 'Mid-price'
else 'Cheap'
end as 'price_range'
 from order_items 
 INNER JOIN
    products AS p USING (product_id)
 inner join product_category_name_translation pnt USING (product_category_name)
 where pnt.product_category_name_english IN ('computers' , 'computers_accessories',
        'pc_gamer',
        'telephony',
        'tablets_printing_image',
        'audio',
        'electronics') order by price DESC;
        
select count(order_id) from (select price,
case when price > 1000 then 'Expensive'
when price > 100 then 'Mid-price'
else 'Cheap'
end as 'price_range'
 from order_items 
 INNER JOIN
    products AS p USING (product_id)
 inner join product_category_name_translation pnt USING (product_category_name)
 where pnt.product_category_name_english IN ('computers' , 'computers_accessories',
        'pc_gamer',
        'telephony',
        'tablets_printing_image',
        'audio',
        'electronics') order by price DESC) as products_popular;
        
SELECT 
    CASE
        WHEN oi.price > 1000 THEN 'Expensive'
        WHEN oi.price > 100 THEN 'Mid-price'
        ELSE 'Cheap'
    END AS price_range,
    COUNT(*) AS number_of_sales
FROM
    order_items AS oi
        INNER JOIN
    products AS p USING (product_id)
        INNER JOIN
    product_category_name_translation AS pnt USING (product_category_name)
WHERE
    pnt.product_category_name_english IN ('computers' , 'computers_accessories',
        'pc_gamer',
        'telephony',
        'tablets_printing_image',
        'audio',
        'electronics')
GROUP BY price_range
ORDER BY number_of_sales DESC;