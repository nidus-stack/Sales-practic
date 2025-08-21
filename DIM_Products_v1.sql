SELECT 
  p.ProductKey, 
  p.ProductAlternateKey AS ProductItemCode 
  --   ,[ProductSubcategoryKey]
  --    ,[WeightUnitMeasureCode]
  --   ,[SizeUnitMeasureCode]
  , 
  p.EnglishProductName AS [Product Name], 
  ps.EnglishProductSubcategoryName AS [Sub Category] -- joined in as sub Category Table 
  , 
  pc.EnglishProductCategoryName AS [Product Category] -- joined in from Category Table 
  --,[SpanishProductName]
  --,[FrenchProductName]
  --,[StandardCost]
  --,[FinishedGoodsFlag]
  , 
  p.[Color] AS [Product Colour] 
  -- ,[SafetyStockLevel]
  -- ,[ReorderPoint]
  -- ,[ListPrice]
  , 
  p.[Size] AS [Product Size] 
  --   ,[SizeRange]
  --   ,[Weight]
  --   ,[DaysToManufacture]
  , 
  p.[ProductLine] AS [Product Line] 
  --      ,[DealerPrice]
  --    ,[Class]
  --    ,[Style]
  , 
  p.[ModelName] AS [Product Model Name]
  --      ,[LargePhoto]
  , 
  p.[EnglishDescription] AS [Product Description]
  --      ,[FrenchDescription]
  --    ,[ChineseDescription]
  --  ,[ArabicDescription]
  -- ,[HebrewDescription]
  -- ,[ThaiDescription]
  -- ,[GermanDescription]
  --  ,[JapaneseDescription]
  --  ,[TurkishDescription]
  --    ,[StartDate]
  --    ,[EndDate]
  , 
  ISNULL (p.Status, 'OutDated') AS [Product Status] 
FROM 
  dbo.DimProduct AS P 
  LEFT JOIN dbo.DimProductSubcategory AS ps ON ps.ProductSubcategoryKey = p.ProductSubcategoryKey 
  LEFT JOIN dbo.DimProductCategory AS pc ON ps.ProductCategoryKey = pc.ProductCategoryKey 
ORDER by 
  p.ProductKey asc
