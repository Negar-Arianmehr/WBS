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

/*
FROM SOLUTIONS IN GOOGLE DRIVE
=========================================================================================
=========================================================================================
=========================================================================================
-- FROM SOLUTIONS IN GOOGLE DRIVE*/
/*****
In relation to the products:
*****/

-- What categories of tech products does Magist have?
-- e.g.
-- "audio", 
-- "electronics", 
-- "computers_accessories", 
-- "pc_gamer", 
-- "computers", 
-- "tablets_printing_image", 
-- "telephony";

-- How many products of these tech categories have been sold (within the time window of the database snapshot)? 
SELECT COUNT(DISTINCT(oi.product_id)) AS tech_products_sold
FROM order_items oi
LEFT JOIN products p 
	USING (product_id)
LEFT JOIN product_category_name_translation pt
	USING (product_category_name)
WHERE product_category_name_english = "audio"
OR product_category_name_english =  "electronics"
OR product_category_name_english =  "computers_accessories"
OR product_category_name_english =  "pc_gamer"
OR product_category_name_english =  "computers"
OR product_category_name_english =  "tablets_printing_image"
OR product_category_name_english =  "telephony";
	-- 3390

-- What percentage does that represent from the overall number of products sold?
SELECT COUNT(DISTINCT(product_id)) AS products_sold
FROM order_items;
	-- 32951
    
SELECT 3390 / 32951; -- This step can also be done on a calculator
	-- 0.1029, therefore 10%

-- What’s the average price of the products being sold?
SELECT ROUND(AVG(price), 2)
FROM order_items;
	-- 120.65

-- Are expensive tech products popular? *
-- * TIP: Look at the function CASE WHEN to accomplish this task.
SELECT COUNT(oi.product_id) AS number_of_sales, 
	CASE 
		WHEN price > 1000 THEN "Expensive"
		WHEN price > 100 THEN "Mid-range"
		ELSE "Cheap"
	END AS "price_range"
FROM order_items oi
LEFT JOIN products p
	ON p.product_id = oi.product_id
LEFT JOIN product_category_name_translation pt
	USING (product_category_name)
WHERE pt.product_category_name_english IN ("audio", "electronics", "computers_accessories", "pc_gamer", "computers", "tablets_printing_image", "telephony")
GROUP BY price_range
ORDER BY 1 DESC;
	-- 11361 cheap
    -- 4263 mid-range
    -- 174 expensive