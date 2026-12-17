# WBS (Data Analytics Course)

We have bonch of Project

# Project 1:
## Data-Driven Businesses with SQL & Tableau

Assist Eniac, an e-commerce company, in making a critical business decision by analysing data with SQL and creating an interactive Tableau dashboard.
It’s the fall of 2018. 

Eniac is a Spain-founded online marketplace that has expanded to other neighboring countries, positioning itself as a premier destination for Apple products and curated accessories. While they offer core hardware like iPhones, Macs, and iPads, they differentiate themselves through a specialized catalog of curated / high-priced Apple-compatible accessories and personalized tech support.
In addition to offering a wide catalog of products at competitive prices, Eniac provides friendly and professional tech support and consultation to its customers. direct contact with the customers is at the core of the company. 
Here are some numbers that will help you understand Eniac’s scope (data from April 2017 to March 2018):

They sought someone who can find meaning in data and effectively communicate insights and recommendations to other departments. 
it’s essential to incorporate the overall business strategy as an integral part of your everyday tasks, 
Eniac is exploring an expansion to the Brazilian market. 
The problem for Eniac is the lack of knowledge of such a market. The company doesn’t have ties with local providers, package delivery services, or customer service agencies. 
Is Magist a good fit for high-end tech products?
Are orders delivered on time?
Magist. Magist is a Brazilian Software as a Service company that offers a centralized order management system to connect small and medium-sized stores with the biggest Brazilian marketplaces 
Magist provides after-sales services such as stock and warehouse management, product shipment, and customer service related to the shipment. it has signed advantageous contracts with the marketplaces and with the Post Office, thus reducing the cost of fees and, most importantly, the bureaucracy involved in getting things started. 
Note that Magist differs from e-commerce platforms like Amazon or eBay. Eniac will continue selling its products in Brazil through its own website and brand. 

 There are two main concerns:
Eniac’s catalogue is 100% tech products and heavily based on Apple-compatible accessories. It is not clear that Magist is a good partner for these high-end tech products.
Among Eniac’s efforts to have happy customers, fast deliveries are key. The delivery fees resulting from Magist’s deal with the public Post Office might be cheap, but at what cost? Are deliveries fast enough?
 you will be the one exploring Magist’s database. At the end of this project, you will meet the head of Eniac and deliver your recommendations.  
At the end of this project, you will meet the head of Eniac and deliver your recommendations.  

presentation :
The main purpose of the presentation is to recommend whether or not to sign the deal with Magist. Your recommendation should be based on a clear story created from the information you get from the given dataset and your own research about the Brazilian market, like current trends, business opportunities, and competitors. 




 Understand the schema

Let’s focus first of all on some tables that are just collections of items, independent of any transaction:

products. contains a row for each product available for sale.
Which kind of prouduct they sell? tech product also?

product_category_name_translation. contains a relation of product categories in its original language, Portuguese, and English.
Which kind of prouduct they sell? tech product also?

sellers. contains a row for each one of the sellers registered in Magist’s marketplace.
customers. contains a row for each customer that has made a purchase.
Which kinds companies do work with magist ? Are they successful in their business? Their customers happy with them?

geo. contains a relation between zip codes, coordinates, and states, to obtain more precise information about sellers and customers.
Which part of country have more interest about technology and new things?

Unless a new customer makes a purchase, a new product is released, or a new seller is registered, these tables remain unchanged during a transaction. The following tables are the ones responsible for capturing a purchase:
orders. every time that an order is placed, a row is inserted in this table. Even if the order contains multiple products, here it will be reflected as a single row with an order_id that uniquely identifies it.
order_items. this table contains one row for each individual product of an order.
as each order can contain multiple products, which can come from a different seller, have a different price, etc., the order_items table stores this information. 
Both tables can be linked together by the order_id column: 
order_payments. customers can pay an order with different methods of payment.  Every time a payment is made a row is inserted here. An order can be paid in installments, which means that a single order can have many separate payments.
Maby the method of payment will be important?
order_reviews. customers can leave multiple reviews corresponding to the order they placed.
Maybe one persone has some bad or good reviews, we have to check, who knows?

Since this is an external database and has been partially anonymized, we do not have the names of the products. But we do know which categories products belong to. This is the closest we can get to knowing what sellers are offering in the Magist marketplace. 


# Project 2:
## Eniac’s Discount Strategy
### whether or not it’s beneficial to discount products

Marketing Team : offering discounts is beneficial in the long run. 
The main investors : prefer that the company positions itself in the quality segment, rather than competing to offer the lowest prices in the market. 
BUSINESS QUESTIONS:
How many products are being discounted?
How big are the offered discounts as a percentage of the product prices?
How do seasonality and special dates (Christmas, Black Friday) affect sales?
How should products be classified into different categories to simplify reports and analysis?
What is the distribution of product prices across different categories?
How could data collection be improved?


the data appears to have some inconsistencies —it must have been corrupted. 
In short, you will have to assess the data quality of the dataset and take on many data cleaning tasks before you can even start to think about the business questions. 
 The real value good Data Analysts and Scientists can bring is usually to make dirty data usable and trustable — with the necessary disclaimers. 


Here’s a description of each table and its columns:
orders.csv – Every row in this file represents an order.
order_id – a unique identifier for each order
created_date – a timestamp for when the order was created
total_paid – the total amount paid by the customer for this order, in euros
state 
“Shopping basket” – products have been placed in the shopping basket
“Place Order” – the order has been placed, but is awaiting shipment details 
“Pending” – the order is awaiting payment confirmation
“Completed” – the order has been placed and paid, and the transaction is completed.
“Cancelled” – the order has been cancelled and the payment returned to the customer.
orderlines.csv – Every row represents each one of the different products involved in an order.
id – a unique identifier for each row in this file
id_order – corresponds to orders.order_id
product_id – an old identifier for each product, nowadays not in use
product_quantity – how many units of that product were purchased on that order
sku – stock keeping unit: a unique identifier for each product
unit_price – the unitary price (in euros) of each product at the moment of placing that order
date – timestamp for the processing of that product
products.csv
sku – stock keeping unit: a unique identifier for each product
name – product name
desc – product description
price – base price of the product, in euros
promo_price – promotional price, in euros
in_stock – whether or not the product was in stock at the moment of the data extraction
type – a numerical code for product type
brands.csv
short – the 3-character code by which the brand can be identified in the first 3 characters of products.sku
long – brand name

📝 Initial exploration with pandas

I finds this problems:
orderlines.csv 
Numerical Price : #finds values containing more than one decimal point.
Product_id : all values are indeed 0, we need to investigate why or remove it?
Date: converting the date column from string (object) to datetime. 
Product_quantity : df_orderlines_c['product_quantity'].describe()
max() = 999
           Sku : there is in two dataset,
Orders.csv
Total_paid: There is 5 NaN values in it,All five missing values belong to orders with state Pending.


Name of column: We have order_id in orders and id_order in orderlines
Created_date : is str
Products.csv
SKU: have 8,746 completely duplicated rows 
.isna().sum() : type     50 ,desc     7,price     46,  
We dont have 0 or negative value in promo_price
For price > 5000,check sku PAC0499 and PAC0497 : two different model with same price
Sku : THU0062 , THU0061  are completely same
Sku : LGE0061 , LGE0055-A > same name, different desc, one NaN,
String: price, promo_price and type are strings.
     Price and promo_price : have decimal point,
499.89
    499 euros and 89 cents
499.899
       499.899 euros (three decimal places)

# Data cleaning:
Check Duplicated .druplicated()>> they have complicity same value
.info()  > we can find null value, type of data
Missing value  >> .isna.value_counts()normalize = True >> with percentage we understand that this missing number makes sense to delete or not. For delete you use dropna(axis= 0). But if we want to keep them we have some solution(average, number before, number after,impute values, you have to find a way)time is important. 
DataTypes : change them in correct way
They are the question for asking
How many orders are there?
How many products are there?
What period of time do these orders comprise?
How many orders are Completed?
How should revenue be computed?
“How many products were sold in one particular order?” or “How many orders were placed in January 2017?” is essentially grouping and aggregating data. 


📚 DataFrame.groupby()


Aggregating data:
Splitting data in groups
Applying function to every group
Combining the results into single data structure
