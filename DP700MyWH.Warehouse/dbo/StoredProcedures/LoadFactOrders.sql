CREATE PROC [dbo].LoadFactOrders
AS
BEGIN
insert into DP700MyWH.dbo.FactOrders
select *
from DP700MyLH.Staging.Orders s
where s.OrderDate > (select max(d.OrderDate) from DP700MyWH.dbo.FactOrders d)

END