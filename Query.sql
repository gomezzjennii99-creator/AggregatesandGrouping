/* 1. How many suppliers are there? Use a query! */

/* 2. What is the sum of all the employee's salaries? */
SELECT
	round( sum(salary) , 2)
FROM   
	employees;
 

/* 3. What is the price of the cheapest item that Northwind sells?
SELECT
	unitprice*/


/*
4. What is the average price of items that Northwind sells?
*/
/*
5. What is the price of the most expensive item that Northwind sells?*/

SELECT
	max(unitprice)
FROM
	PRODUCTS;

/*
6. What is the supplier ID of each supplier and the number of items they supply?
You can answer this query by only looking at the Products table.*/
SELECT
	supplierid ,
    count(productid) ,
    max(unitprice) ,
    min(unitprice) ,
    avg(unitprice) 
FROM
	products
group by
	supplierid;

/*
7. What is the category ID of each category and the average price of each item in the
category? You can answer this query by only looking at the Products table.*/
SELECT
	categoryid,
    avg(unitprice) as avg_price,
    count(productid),
    min(unitprice) ,
     max(unitprice)
FROM
	products
GROUP BY
categoryid
ORDER BY
avg_price;

/*
8. For suppliers that provide at least 5 items to Northwind, what is the supplier ID of
each supplier and the number of items they supply? You can answer this query
by only looking at the Products table.*/
SELECT
	supplierid
FROM
	PRODUCTS
GROUP BY
	supplierid
HAVING
		numOfProducts >= 5;
    

/*
9. List the product id, product name, and inventory value (unit price * units on
hand). Sort the results in descending order by value. If two or more have the
same value, order by product name.*/
SELECT
	productid,
    productname, 
    (unitprice * unitsinstock) as invertory_value
FROM
	products
order by 
		inventory_value DESC, productname


