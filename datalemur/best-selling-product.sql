sql
-- Best-Selling Product - Amazon (DataLemur, Medium)
-- https://datalemur.com/questions/best-selling-products

WITH most_selling_products AS (
  SELECT category_name, 
         product_name, 
         RANK() OVER(PARTITION BY p.category_name 
                     ORDER BY sales_quantity DESC, rating DESC) AS most_selling_product_ind 
  FROM products p 
  JOIN product_sales ps ON p.product_id=ps.product_id
)
SELECT category_name, product_name
FROM most_selling_products
WHERE most_selling_product_ind = 1
ORDER BY category_name;
