SELECT
    EXTRACT(YEAR FROM InvoiceDate) AS year,
    EXTRACT(MONTH FROM InvoiceDate) AS month,
    SUM(Quantity * UnitPrice) AS revenue,
    COUNT(DISTINCT InvoiceNo) AS order_volume
FROM online_retail
WHERE InvoiceDate >= '2010-01-01'
  AND InvoiceDate < '2012-01-01'
GROUP BY
    EXTRACT(YEAR FROM InvoiceDate),
    EXTRACT(MONTH FROM InvoiceDate)
ORDER BY
    year,
    month;