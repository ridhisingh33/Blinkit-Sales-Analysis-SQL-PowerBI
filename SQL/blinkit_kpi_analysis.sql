CREATE DATABASE blinkit_db;
USE blinkit_db;
SELECT COUNT(*) AS total_rows FROM `blinkit-data`;
SELECT * FROM `blinkit-data` LIMIT 10;
SET SQL_SAFE_UPDATES = 0;
UPDATE `blinkit_data`
SET `Item Fat Content` = CASE
    WHEN `Item Fat Content` IN ('LF', 'low fat') THEN 'Low Fat'
    WHEN `Item Fat Content` = 'reg' THEN 'Regular'
    ELSE `Item Fat Content`
END;
SELECT `Item Fat Content`, COUNT(*) AS item_count
FROM `blinkit-data`
GROUP BY `Item Fat Content`;
SHOW COLUMNS FROM `blinkit-data`;
ALTER TABLE `blinkit-data` 
CHANGE COLUMN `ï»¿Item Fat Content` `Item Fat Content` VARCHAR(50);
SET SQL_SAFE_UPDATES = 0;
UPDATE `blinkit-data`
SET `Item Fat Content` = 
CASE
    WHEN `Item Fat Content` IN ('LF', 'low fat') THEN 'Low Fat'
    WHEN `Item Fat Content` = 'reg' THEN 'Regular'
    ELSE `Item Fat Content`
END;
SELECT 
    CAST(SUM(Sales) / 1000000 AS DECIMAL(10,2)) AS Total_Sales_Millions,
    CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
    COUNT(*) AS No_Of_Items,
    CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM `blinkit-data`;
SELECT 
    `Item Fat Content`,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
    COUNT(*) AS No_Of_Items
FROM `blinkit-data`
GROUP BY `Item Fat Content`
ORDER BY Total_Sales DESC;
SELECT 
    `Item Type`,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM `blinkit-data`
GROUP BY `Item Type`
ORDER BY Total_Sales DESC
LIMIT 5;
SELECT 
    `Outlet Location Type`,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
    COUNT(*) AS No_Of_Items
FROM `blinkit-data`
GROUP BY `Outlet Location Type`
ORDER BY Total_Sales DESC;