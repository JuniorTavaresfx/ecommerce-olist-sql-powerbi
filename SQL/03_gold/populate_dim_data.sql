DECLARE @DataInicio DATE = '2016-01-01';
DECLARE @DataFim DATE = '2018-12-31';

WHILE @DataInicio <= @DataFim
BEGIN

    INSERT INTO gold.dim_data

    VALUES
    (
        @DataInicio,
        YEAR(@DataInicio),
        DATEPART(QUARTER,@DataInicio),
        MONTH(@DataInicio),
        DATENAME(MONTH,@DataInicio),
        DAY(@DataInicio),
        DATENAME(WEEKDAY,@DataInicio)
    );

    SET @DataInicio =
    DATEADD(DAY,1,@DataInicio);

END;
