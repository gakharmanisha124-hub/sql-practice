create database Gamezone;
use Gamezone;
create table Products(
Product_ID int auto_increment primary key,
Product_name varchar(120),
Category varchar(50),
Brand varchar(50),
Price int,
Stock int,
Rating Float);
select * from Products;
INSERT INTO products (product_name, category, brand, price, stock, rating)
 VALUES 
 ('PlayStation 5', 'Console', 'Sony', 55000, 10, 4.8),
 ('Xbox Series X', 'Console', 'Microsoft', 52000, 8, 4.7),
 ('Gaming Mouse', 'Accessories', 'Logitech', 2500, 25, 4.3),
 ('Mechanical Keyboard', 'Accessories', 'Redragon', 3500, 15, 4.5), 
 ('Gaming Headset', 'Accessories', 'Razer', 5000, 12, 4.6), 
('GTA V', 'Game', 'Rockstar', 2000, 30, 4.9),
 ('FIFA 25', 'Game', 'EA Sports', 4000, 20, 4.4),
 ('Gaming Laptop', 'Laptop', 'Asus', 85000, 5, 4.7);
 select Product_name,Price from Products;# select column of my specific needs
 --  Return all products in the Laptop category.-- 
 select * from Products
 where category="Laptop";
 --  Return all products manufactured by Sony. 
 select * from Products
 where Brand="Sony";
 -- Return products with a rating greater than 4.5.
 select * from Products
 where Rating>4.5;
 -- Return products priced below ₹5,000.
 select * from Products
 where Price<=5000;
 -- Return products with stock greater than 10. 
 select * from Products
 where Stock>=10;
 -- Return all products in the Accessories category.
 select * from Products
 where Category= "Accessories";
 -- Find products priced between ₹2,000 and ₹10,000.
 select * from Products
 where Price between 2000 and 10000;
 -- 2. Find products from either Sony or Microsoft.
 select * from Products
 where Brand in ("Sony", "Microsoft");
 --  3. Find products that do not belong to the Game category.
 select * from Products
 where Category not in ("Game");
 --  4. Find products with rating above 4.0 and stock above 5.
 select * from Products 
 where Rating>=4.0 and Stock>5;
 --  5. Find product names that start with the letter G.
select * from Products
where Product_name like "G%";
--  6. Find product names that contain the word Gaming.
select * from Products
where Product_name like "%Gaming%";
--  7. Find products whose price is one of these values: 2000, 4000 or 5000.
select * from Products
where Price in (2000 ,4000,5000);
-- 8. Find products where stock is below 10 or rating is above 4.5. 
select * from Products
where Stock < 10 or Rating > 4.5;
-- 1. Sort products from lowest price to highest price.
select * from Products
order by Price  asc ;
--  2. Sort products from highest price to lowest price.
select * from Products
order by Price desc;
--  3. Return the 5 most expensive products.
select * from Products
order by Price desc
limit 5;
--  4. Return the 3 highest-rated products.
select * from Products
order by Rating desc
limit 3;
--  5. Display each product category only once.
select distinct category from Products;
--  6. Display each brand only once. 
select distinct brand from Products;
--  7. Return the 5 least expensive products.
select * from products
order by Price asc
limit 5;
-- . Update product information
 -- Increase the price of PlayStation 5. 
 update Products
 set Price= Price+1000
 where Product_Id=1;
 -- 2. Set the stock of Gaming Mouse to 50. 
 update Products
 set Stock=50
 where Product_id=3;
 -- 3. Change the rating of GTA V to 5.0.
 update Products
 set Rating = 5.0
 where Product_Id=6;
-- 4. Change the brand of a product you choose.
update Products
set Brand="HP"
where Product_id=3;
 -- 5. Increase the price of every product in the Accessories category by 10%.
--  set sql_safe_updates=0
 update Products
 set Price = Price*1.10
 where Category="Accesssories";
 -- 1. Delete the product named FIFA 25. 
 delete from Products
 where Product_name="FIFA 25";
 -- 2. Delete all products whose stock quantity is zero. 
 delete from Products
 where Stock=0;
 -- 3. Delete products with a rating below 3.
 delete from Products
 where Rating>3;
 -- 4. Delete one product using its product_id.
 delete from Products
 where Product_ID=1;

 
 
 
 
 
 
 
 
 
 


