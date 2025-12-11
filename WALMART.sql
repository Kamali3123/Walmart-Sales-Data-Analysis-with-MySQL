SELECT 
time,
   (CASE 
       WHEN time BETWEEN "00:00:00" AND "11:59:59" THEN "MORNING"
       WHEN time BETWEEN "12:01:00" AND "16:00:00" THEN "AFTERNOON"
       ELSE 'EVENING'
	END
	) AS time_of_date
FROM wal_sales;


ALTER TABLE wal_sales ADD COLUMN time_of_date VARCHAR(20);
UPDATE wal_sales
SET time_of_day =(
CASE 
       WHEN time BETWEEN "00:00:00" AND "11:59:59" THEN "MORNING"
       WHEN time BETWEEN "12:01:00" AND "16:00:00" THEN "AFTERNOON"
       ELSE 'EVENING'
	END
    );
    
    -- day_name--
    SELECT 
    DATE,
    dayname(DATE) AS day_NAME
    FROM wal_sales;
    ALTER TABLE wal_sales ADD COLUMN day_NAME VARCHAR(10);
    UPDATE wal_sales
    SET daY_NAME=dayname(DATE);
    
    
-- ------------------------------------------------------------------------------------------------------------------------------
-- ----------------------------------------------GENERIC------------------------------------------------------------------------
 SELECT DISTINCT CITY FROM wal_sales;   
 SELECT DISTINCT branch FROM wal_sales; 
 
-- ---------------------------------------------------------------------------------------------------------------------------------
-- ------------------------------------------------PRODUCT--------------------------------------------------------------------------
SELECT COUNT( DISTINCT PRODUCT_LINE) FROM wal_sales;
 SELECT PAYMENT_METHOD,
 COUNT(PAYMENT_METHOD) AS CNT
 FROM wal_sales
 GROUP BY payment_method
    ORDER BY CNT DESC;
--      ----------------------------------------------------------------------------------------------------------------------------
-- ---------------------------------------------------------------------------------------------------------------------------------
SELECT 
product_line,
COUNT(product_line) AS cnt
FROM wal_sales
group by product_line
order by cnt DESC;    
-- ------------------------------------------------------------------------------------------------------------------------------------
-- -----------------------------------------------------------------------------------------------------------------------------

SELECT
 month_name AS month,
  SUM(total) AS total_revenue
 FROM wal_sales
 GROUP BY month_name
 ORDER BY total_revenue DESC;
 -- -----------------------------------------------------------------------------------------------------------------------------
 ----------------------------------------------------------------------------------------------------------------------------------
 SELECT 
 month_name AS month ,
 sum(cogs) 
  FROM wal_sales
 GROUP BY month_name;
 -- ---------------------------------------------------------------------------------------------------------------------------------
 -- ---------------------------------------------------------------------------------------------------------------------------------
SELECT
product_line ,
SUM(total) as total_revenue
FROM wal_sales
GROUP BY PRODUCT_LINE
ORDER BY TOTAL_REVENUE DESC;
-- --------------------------------------------------------------------------------------------------------------------------------
-- ---------------------------------------------------------------------------------------------------------------------------------
  SELECT
 CITY,
 branch,
SUM(total) as total_revenue
FROM wal_sales
GROUP BY CITY,BRANCH
ORDER BY TOTAL_REVENUE DESC;
 
 -- -----------------------------------------------------------------------------------------------------------------
 -- -----------------------------------------------------------------------------------------------------------------
 SELECT 
 PRODUCT_LINE,
 AVG(VAT)AS AVG_TAX
 FROM WAL_SALES
 GROUP BY PRODUCT_LINE;
 
 -- -------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------------------------------
SELECT 
BRANCH,
SUM(quantity) AS QTY
FROM wal_sales
GROUP BY BRANCH;
-- -----------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------------
SELECT 
GENDER,
PRODUCT_LINE,
COUNT(GENDER) AS TOTAL_CNT
FROM wal_sales
GROUP BY GENDER,product_line
ORDER BY TOTAL_CNT DESC;
SELECT * FROM walmart.wal_sales;

 
    
    
    
    
    
    
    
    
    
    
    
    
    
    

    
    