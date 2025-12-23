-- Fabric notebook source

-- METADATA ********************

-- META {
-- META   "kernel_info": {
-- META     "name": "sqldatawarehouse"
-- META   },
-- META   "dependencies": {
-- META     "warehouse": {
-- META       "default_warehouse": "e1129d3a-e1f1-9f0a-4bd5-c83aea31379a",
-- META       "known_warehouses": [
-- META         {
-- META           "id": "e1129d3a-e1f1-9f0a-4bd5-c83aea31379a",
-- META           "type": "Datawarehouse"
-- META         }
-- META       ]
-- META     }
-- META   }
-- META }

-- CELL ********************

-- Welcome to your new notebook
-- Type here in the cell editor to add code!


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

SELECT TOP (100) [ProductID],
			[UnitPrice],
			[Category],
			[Name]
FROM [DP700MyWH].[dbo].[DimProduct]

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

UPDATE dbo.DimProduct
set UnitPrice = UnitPrice / 10

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

SELECT TOP (100) [ProductID],
			[UnitPrice],
			[Category],
			[Name]
FROM [DP700MyWH].[dbo].[DimProduct]

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
