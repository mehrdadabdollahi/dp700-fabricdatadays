CREATE TABLE [dbo].[FactOrders] (

	[OrderID] bigint NULL, 
	[CustomerID] bigint NULL, 
	[ProductID] bigint NULL, 
	[Quantity] bigint NULL, 
	[Total] float NULL, 
	[OrderDate] datetime2(6) NULL, 
	[UnitPrice] float NULL
);