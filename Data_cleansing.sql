--- DEFINE PRIMARY KEY

-- 1. Primary key tabel Customer: 
ALTER TABLE product.customers
ADD PRIMARY KEY (CustomerID) NOT ENFORCED;

-- 2. Primary key tabel Orders:
ALTER TABLE product.orders
ADD PRIMARY KEY (ProdNumber) NOT ENFORCED;

-- 3. Primary key tabel Products: 
ALTER TABLE product.products
ADD PRIMARY KEY (Category) NOT ENFORCED;

-- 4. Primary key tabel ProductCategory: 
ALTER TABLE product.productcategory
ADD PRIMARY KEY (CategoryID) NOT ENFORCED;


--- RELATIONSHIP TABLE


-- 1. Not used customer table as foreign key

-- 2. Relationship (Foreign Key) tabel Orders
ALTER TABLE product.orders
ADD CONSTRAINT FK_Orders_Customers
FOREIGN KEY (CustomerID) REFERENCES product.customers(CustomerID) NOT ENFORCED;

-- 3. Relationship (Foreign Key) tabel Products
ALTER TABLE product.products
ADD CONSTRAINT FK_Orders_Products
FOREIGN KEY (ProdNumber) REFERENCES product.orders(ProdNumber) NOT ENFORCED;

-- 4. Relationship (Foreign Key) tabel ProductCategory
ALTER TABLE product.productcategory
ADD CONSTRAINT FK_Products_ProductCategory
FOREIGN KEY (CategoryID) REFERENCES product.productcategory(Category) NOT ENFORCED;



--- TABLE MASTER


SELECT 
  o.Date AS order_date,
  pc.CategoryName,
  p.ProdName AS product_name,
  SAFE_CAST(REPLACE(CAST(p.Price AS STRING), ',', '.') AS FLOAT64) AS product_price,
  o.Quantity AS order_qty,
  ROUND(SAFE_CAST(REPLACE(CAST(p.Price AS STRING), ',', '.') AS FLOAT64) * o.Quantity, 2) AS total_sales,
  c.CustomerEmail AS cust_email,
  c.CustomerCity
FROM `bank-muamalat-project-486508.product.orders` AS o
JOIN `bank-muamalat-project-486508.product.customers` AS c 
  ON o.CustomerID = c.CustomerID
JOIN `bank-muamalat-project-486508.product.products` AS p 
  ON o.ProdNumber = p.ProdNumber
JOIN `bank-muamalat-project-486508.product.productcategory` AS pc 
  ON SAFE_CAST(p.Category AS INT64) = pc.CategoryID
ORDER BY order_date ASC;