USE [DWSales]
GO

INSERT INTO [dbo].[DimTime]
           ([DayKey]
           ,[DayDescription]
          
           ,[DayNumberInYear]
          ,WeekNumberInYear
          ,MonthKey
		  ,MonthShortName
		    ,MonthNumberInYear
			,MonthLongName


           ,[QuarterKey]
           ,[QuarterDescription]
           ,[YearDescription]
         
		    ,WeekKey
          
 )
select [Date]
,[Date] DayDescription
      ,[Day_of_Yr]
	   ,[weeknum]
	     , [Fiscal Per]
		 ,month_name
		  ,[Month]
		   ,  [Mnth_of_Yr_Long]
		   ,[Qtr_of_Yr]
		    ,[Qtr_of_Yr]
			, [Year]
	
      ,[weekkey]
	    FROM [DWSales].[dbo].[tmpNewCaendarFromExcel2026]


