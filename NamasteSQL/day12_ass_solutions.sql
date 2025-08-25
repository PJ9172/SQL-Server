-- write a user defined functions  which takes 2 input parameters of DATE data type. 
-- The function should return no of business days between the 2 dates.
-- note -> if any of the 2 input dates are falling on saturday or sunday then function should use immediate Monday 
-- date for calculation

-- example if we pass dates as 2022-12-18 and 2022-12-24..then it should calculate business days 
-- between 2022-12-19 and 2022-12-26

CREATE FUNCTION dbo.GetBusinessDays(@d1 DATE, @d2 DATE)
RETURNS INT
AS
BEGIN
    -- Ensure @d1 is always the smaller date
    IF @d1 > @d2
    BEGIN
        DECLARE @temp DATE = @d1
        SET @d1 = @d2
        SET @d2 = @temp
    END
    -- Adjust @d1 if it falls on a weekend
    WHILE DATEPART(WEEKDAY, @d1) IN (1, 7) -- 1 = Sunday, 7 = Saturday
        SET @d1 = DATEADD(DAY, 1, @d1)

    -- Adjust @d2 if it falls on a weekend
    WHILE DATEPART(WEEKDAY, @d2) IN (1, 7)
        SET @d2 = DATEADD(DAY, 1, @d2)

    DECLARE @businessDays INT = 0
    DECLARE @currentDate DATE = @d1

    -- Loop through the date range and count business days
    WHILE @currentDate <= @d2
    BEGIN
        IF DATEPART(WEEKDAY, @currentDate) NOT IN (1, 7) -- Exclude weekends
            SET @businessDays = @businessDays + 1

        SET @currentDate = DATEADD(DAY, 1, @currentDate)
    END

    RETURN @businessDays
END;

SELECT dbo.GetBusinessDays('2022-12-18', '2022-12-24') AS BusinessDays;