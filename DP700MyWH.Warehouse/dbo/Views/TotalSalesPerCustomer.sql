-- Auto Generated (Do not modify) 93D8F0C7FC9811428A873C19A48FBFA252B3C487DB96C2815C2A4E25AB2A63D0
create view dbo.TotalSalesPerCustomer
as
SELECT c.FullName,sum(o.Total) as TotalSalesAmount,count(distinct o.OrderID) as TotalSalesCount
from dbo.FactOrders o
inner join dbo.DimCustomer c
on c.CustomerID=o.CustomerID
group by c.FullName