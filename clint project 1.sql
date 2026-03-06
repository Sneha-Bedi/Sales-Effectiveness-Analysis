USE project_sales;
SHOW TABLES;
SELECT * FROM data LIMIT 10;
SELECT COUNT(*) FROM data;
DESCRIBE data;
SELECT * FROM data LIMIT 20;
SELECT * FROM data LIMIT 10;
DESCRIBE data;
SELECT COUNT(*) AS Total_Leads FROM data;
SELECT DISTINCT Status FROM data;
SELECT Status, COUNT(*) AS Total
FROM data
GROUP BY Status
ORDER BY Total DESC;
SELECT 
    COUNT(*) AS Total_Leads,
    SUM(CASE WHEN Status = 'CONVERTED' THEN 1 ELSE 0 END) AS Converted_Leads,
    (SUM(CASE WHEN Status = 'CONVERTED' THEN 1 ELSE 0 END) / COUNT(*)) * 100 
    AS Conversion_Rate_Percentage
FROM data;
SELECT 
    Sales_Agent,
    COUNT(*) AS Total_Leads,
    SUM(CASE WHEN Status = 'CONVERTED' THEN 1 ELSE 0 END) AS Converted_Leads
FROM data
GROUP BY Sales_Agent
ORDER BY Converted_Leads DESC;
SELECT 
    Source,
    COUNT(*) AS Total_Leads,
    SUM(CASE WHEN Status = 'CONVERTED' THEN 1 ELSE 0 END) AS Converted
FROM data
GROUP BY Source
ORDER BY Converted DESC;
SELECT 
    Source,
    COUNT(*) AS Total_Leads,
    SUM(CASE WHEN Status = 'CONVERTED' THEN 1 ELSE 0 END) AS Converted,
    (SUM(CASE WHEN Status = 'CONVERTED' THEN 1 ELSE 0 END) / COUNT(*)) * 100 
    AS Conversion_Rate_Percentage
FROM data
GROUP BY Source
ORDER BY Conversion_Rate_Percentage DESC;
SELECT 
    Sales_Agent,
    COUNT(*) AS Total_Leads,
    SUM(CASE WHEN Status = 'CONVERTED' THEN 1 ELSE 0 END) AS Converted,
    (SUM(CASE WHEN Status = 'CONVERTED' THEN 1 ELSE 0 END) / COUNT(*)) * 100 
    AS Conversion_Rate_Percentage
FROM data
GROUP BY Sales_Agent
ORDER BY Conversion_Rate_Percentage DESC;
SELECT 
    Location,
    COUNT(*) AS Total_Leads,
    SUM(CASE WHEN Status = 'CONVERTED' THEN 1 ELSE 0 END) AS Converted
FROM data
GROUP BY Location
ORDER BY Converted DESC;
SELECT 
    Delivery_Mode,
    COUNT(*) AS Total_Leads,
    SUM(CASE WHEN Status = 'CONVERTED' THEN 1 ELSE 0 END) AS Converted,
    (SUM(CASE WHEN Status = 'CONVERTED' THEN 1 ELSE 0 END) / COUNT(*)) * 100 
    AS Conversion_Rate_Percentage
FROM data
GROUP BY Delivery_Mode
ORDER BY Conversion_Rate_Percentage DESC;
SELECT 
    Status,
    COUNT(*) AS Total
FROM data
GROUP BY Status
ORDER BY Total DESC;
SELECT 
    CASE 
        WHEN Status = 'CONVERTED' THEN 'Converted'
        WHEN Status IN ('LOST','Junk Lead','In Progress Negative','Not Responding') THEN 'Dead'
        ELSE 'Active'
    END AS Lead_Category,
    COUNT(*) AS Total
FROM data
GROUP BY Lead_Category;
SELECT 
    DATE_FORMAT(STR_TO_DATE(Created,'%d-%m-%Y'), '%Y-%m') AS Month,
    COUNT(*) AS Total_Leads,
    SUM(CASE WHEN Status = 'CONVERTED' THEN 1 ELSE 0 END) AS Converted
FROM data
GROUP BY Month
ORDER BY Month;
SELECT 
    DATE_FORMAT(STR_TO_DATE(Created, '%d-%m-%Y'), '%Y-%m') AS Month,
    COUNT(*) AS Total_Leads,
    SUM(CASE WHEN Status = 'CONVERTED' THEN 1 ELSE 0 END) AS Converted,
    (SUM(CASE WHEN Status = 'CONVERTED' THEN 1 ELSE 0 END) / COUNT(*)) * 100 
    AS Conversion_Rate_Percentage
FROM data
GROUP BY Month
ORDER BY Month;
SELECT * FROM data;