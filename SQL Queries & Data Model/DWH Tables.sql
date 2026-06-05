CREATE TABLE [dbo].[DWH_Category](
	[Cat_ID] [int] IDENTITY(1,1) NOT NULL,
	[category] [nvarchar](150) NULL,
	[sub_category] [nvarchar](150) NULL
)

CREATE TABLE [dbo].[DWH_Customer](
	[Customer_ID] [int] IDENTITY(1,1) NOT NULL,
	[customer_name] [nvarchar](150) NULL,
	[segment] [nvarchar](150) NULL
)

CREATE TABLE [dbo].[DWH_Date](
	[DateKey] [int] NULL,
	[Date] [date] NULL,
	[Year] [int] NULL,
	[Month] [int] NULL,
	[Day] [int] NULL,
	[Quarter] [int] NULL,
	[is_weekend] [int] NULL,
	[DayName] [nvarchar](150) NULL,
	[MonthName] [nvarchar](150) NULL,
	[DayofWeek] [int] NULL,
	[WeekNo] [int] NULL
)

CREATE TABLE [dbo].[DWH_Fact_Sales](
	[Order_ID] [int] IDENTITY(1,1) NOT NULL,
	[sales] [decimal](18, 2) NULL,
	[quantity] [int] NULL,
	[discount] [decimal](18, 2) NULL,
	[profit] [decimal](18, 2) NULL,
	[shipping_cost] [decimal](18, 2) NULL,
	[OrderPeriority_ID] [int] NULL,
	[product_id] [int] NULL,
	[Ship_DateKey] [int] NULL,
	[Order_DateKey] [int] NULL,
	[Market_id] [int] NULL,
	[Customer_ID] [int] NULL,
	[Category_ID] [int] NULL,
	[Loc_id] [int] NULL
)


CREATE TABLE [dbo].[DWH_Location](
	[Loc_id] [int] IDENTITY(1,1) NOT NULL,
	[country] [nvarchar](150) NULL,
	[state] [nvarchar](150) NULL,
	[postalCode] [int] NULL
) 

CREATE TABLE [dbo].[DWH_Market](
	[Market_id] [int] IDENTITY(1,1) NOT NULL,
	[market] [nvarchar](150) NULL,
	[region] [nvarchar](150) NULL,
	[Loc_id] [int] NULL
)

CREATE TABLE [dbo].[DWH_OBT](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[order_id] [nvarchar](100) NULL,
	[order_date] [date] NULL,
	[ship_date] [date] NULL,
	[ship_mode] [nvarchar](100) NULL,
	[customer_name] [nvarchar](100) NULL,
	[segment] [nvarchar](100) NULL,
	[state] [nvarchar](100) NULL,
	[country] [nvarchar](100) NULL,
	[market] [nvarchar](100) NULL,
	[region] [nvarchar](100) NULL,
	[product_id] [nvarchar](100) NULL,
	[category] [nvarchar](100) NULL,
	[sub_category] [nvarchar](100) NULL,
	[product_name] [nvarchar](100) NULL,
	[sales] [decimal](18, 2) NULL,
	[quantity] [int] NULL,
	[discount] [decimal](18, 2) NULL,
	[profit] [decimal](18, 2) NULL,
	[shipping_cost] [decimal](18, 2) NULL,
	[order_priority] [nvarchar](100) NULL,
	[year] [int] NULL,
	[postalCode] [int] NULL
)

CREATE TABLE [dbo].[DWH_OrderPriority](
	[OrderPeriority_ID] [int] IDENTITY(1,1) NOT NULL,
	[order_priority] [nvarchar](150) NULL,
	[priority_Value] [int] NULL,
	[ship_mode] [nvarchar](150) NULL
)

CREATE TABLE [dbo].[DWH_Product](
	[product_id] [int] IDENTITY(1,1) NOT NULL,
	[product_name] [nvarchar](150) NULL,
	[Cat_ID] [int] NULL
)
