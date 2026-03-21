update DimTime
set		EndOfPeriodFlag = 0
where DayKey >= '2027-01-01' 

;with ctxTime
as
(
SELECT [DayKey]
      ,[DayDescription]
      ,[DayNumberInYear]
      ,[WeekNumberInYear]
      ,[MonthKey]
      ,[MonthShortName]
      ,[MonthLongName]
      ,[QuarterKey]
      ,[QuarterDescription]
      ,[YearDescription]
      ,[WeekKey]
      ,[FiscalQuarterKey]
      ,[EndOfPeriodFlag]
	  ,ROW_NUMBER() over (partition by MonthLongName order by DayKey) rowId
  FROM [DWSales].[dbo].[DimTime]
  where DayKey >= '2027-01-01'
)

,ctxMax
as
(
select	ctx.MonthLongName,
		max(RowId) EndPeriod
from	ctxTime ctx,
		DimTime t
where	ctx.MonthLongName = t.MonthLongName
group by ctx.MonthLongName
)

--update	ctxTime
--set		EndOfPeriodFlag = 1
,ctxEnds
as
(
select t.*
from	ctxTime t,
		ctxMax m
where	t.MonthLongName = m.MonthLongName
and		t.rowId = m.EndPeriod
)

update ctxEnds
set		EndOfPeriodFlag = 1

--update	DimTime 
--set		MonthKey = SUBSTRING(MonthLongName,1,5) + 'P' + SUBSTRING(MonthLongName,6,2)
--  where DayKey >= '2023-02-01'
