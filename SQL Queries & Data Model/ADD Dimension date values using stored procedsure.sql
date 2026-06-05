CREATE PROCEDURE [dbo].[sp_Create_STG_Date]
AS
BEGIN
    SET NOCOUNT ON;

    ---------------------------------------------------
    -- Variables
    ---------------------------------------------------
    DECLARE @StartDate DATE;
    DECLARE @EndDate DATE;

    ---------------------------------------------------
    -- Get Min/Max Dates from ODS_Table
    -- order_date and ship_date are NVARCHAR(150)
    ---------------------------------------------------
    SELECT
        @StartDate = DATEADD(YEAR, -5,
                        MIN(TRY_CONVERT(DATE, order_date))),
        
        @EndDate = DATEADD(YEAR, 5,
                        MAX(TRY_CONVERT(DATE, ship_date)))
    FROM ODS_Table;

    ---------------------------------------------------
    -- Optional: Clear Existing Data
    ---------------------------------------------------
    TRUNCATE TABLE STG_Date;

    ---------------------------------------------------
    -- Generate Dates
    ---------------------------------------------------
    ;WITH DateCTE AS
    (
        SELECT @StartDate AS DateValue

        UNION ALL

        SELECT DATEADD(DAY, 1, DateValue)
        FROM DateCTE
        WHERE DateValue < @EndDate
    )

    ---------------------------------------------------
    -- Insert Into STG_Date
    ---------------------------------------------------
    INSERT INTO STG_Date
    (
        DateKey,
        Date,
        Year,
        Month,
        Day,
        Quarter,
        is_weekend,
        DayName,
        MonthName,
        DayofWeek,
        WeekNo
    )

    SELECT
        CONVERT(INT, FORMAT(DateValue, 'yyyyMMdd')) AS DateKey,

        DateValue                                   AS Date,

        YEAR(DateValue)                             AS Year,

        MONTH(DateValue)                            AS Month,

        DAY(DateValue)                              AS Day,

        DATEPART(QUARTER, DateValue)                AS Quarter,

        CASE
            WHEN DATENAME(WEEKDAY, DateValue) IN ('Friday', 'Saturday')
                THEN 1
            ELSE 0
        END                                         AS is_weekend,

        DATENAME(WEEKDAY, DateValue)                AS DayName,

        DATENAME(MONTH, DateValue)                  AS MonthName,

        DATEPART(WEEKDAY, DateValue)                AS DayofWeek,

        DATEPART(WEEK, DateValue)                   AS WeekNo

    FROM DateCTE
    OPTION (MAXRECURSION 0);

END;