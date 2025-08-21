SELECT 
  [DateKey], 
  [FullDateAlternateKey] AS Date, 
  [DayNumberOfWeek] AS Day, 
  [EnglishDayNameOfWeek] AS WeekNo, 
  -- ,[SpanishDayNameOfWeek]
  --  ,[FrenchDayNameOfWeek]
  --  ,[DayNumberOfMonth]
  --  ,[DayNumberOfYear]
  -- ,[WeekNumberOfYear]
  [EnglishMonthName] AS Month, 
  left([EnglishMonthName], 3) As MonthShort,  -- this is to make the month look shorter and visualise only the first 3 letter
  --  ,[SpanishMonthName]
  --  ,[FrenchMonthName]
  [MonthNumberOfYear] AS MonthNo, 
  [CalendarQuarter] As Quarter, 
  [CalendarYear] As Year 
  -- ,[CalendarSemester]
  -- ,[FiscalQuarter]
  -- ,[FiscalYear]
  -- ,[FiscalSemester]
FROM 
  [AdventureWorksDW2019].[dbo].[DimDate] 
WHERE 
  CalendarYear >= 2019

