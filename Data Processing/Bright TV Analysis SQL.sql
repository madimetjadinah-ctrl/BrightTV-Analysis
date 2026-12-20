---Check for duplicates records
SELECT  userid4,Channel2,RecordDate2,`Duration 2`,UserID0,
COUNT(*) AS duplicate_count
FROM retails.broadcast.brighttv_viewership
GROUP BY userid4,Channel2,RecordDate2,`Duration 2`,UserID0
HAVING COUNT(*) > 1;

SELECT DISTINCT userid4,Channel2,RecordDate2,`Duration 2`,UserID0
--COUNT(*) AS duplicate_count
FROM retails.broadcast.brighttv_viewership;

----Check the number of records
SELECT COUNT(*) AS number_of_records
FROM  retails.broadcast.brighttv_viewership;

---Check for NULL
select  * 
from  retails.broadcast.brighttv_viewership
WHERE (userid4,Channel2,RecordDate2,`Duration 2`,UserID0) IS NULL;


--Check for duplicates records
SELECT  UserID,Name,Surname,Email,Gender,Race,Age,Province,`Social Media Handle`,
COUNT(*) AS duplicate_count
from retails.broadcast.brighttv_user_profiles
GROUP BY UserID,Name,Surname,Email,Gender,Race,Age,Province,`Social Media Handle`
HAVING COUNT(*) > 1;

SELECT DISTINCT UserID,Name,Surname,Email,Gender,Race,Age,Province,'Social Media Handle'
--COUNT(*) AS duplicate_count
from retails.broadcast.brighttv_user_profiles;

----Check the number of records
SELECT COUNT(*) AS number_of_records
from retails.broadcast.brighttv_user_profiles;

---Check for NULL
select  * 
from retails.broadcast.brighttv_user_profiles
WHERE (UserID,Name,Surname,Email,Gender,Race,Age,Province,`Social Media Handle`) IS NULL;

-----------

-- BRIGHTTV CASE STUDY
-- DATA PREPARATION AND CLEANING

SELECT
    v.UserID0,
    v.Channel2,
    v.RecordDate2,
    v.`Duration 2`,
    u.name,
    u.surname,
    u.email,
    u.Gender,
    u.Race,
    u.Age,
    u.Province
FROM retails.broadcast.brighttv_viewership v
LEFT JOIN retails.broadcast.brighttv_user_profiles u ON v.UserID0 = u.UserID;

CREATE OR REPLACE VIEW brighttv_analysis AS
WITH prepared AS (
    SELECT v.UserID0,v.Channel2 AS Channel,
        timestampadd(HOUR,2,try_cast(v.RecordDate2 AS TIMESTAMP)) AS SASTDateTime,
        CAST(v.`Duration 2` AS STRING) AS DurationText,u.Gender,u.Race,u.Province,try_cast(u.Age AS INT) AS Age
    FROM retails.broadcast.brighttv_viewership v
    LEFT JOIN retails.broadcast.brighttv_user_profiles u ON v.UserID0 = u.UserID),
 converted AS (SELECT *, 
        hour(SASTDateTime) AS ViewingHour,
        date(SASTDateTime) AS ViewingDate,date_format(SASTDateTime, 'EEEE') AS DayOfWeek,
        CASE
            WHEN Age BETWEEN 1 AND 17 THEN 'Under 18'
            WHEN Age BETWEEN 18 AND 24 THEN '18-24'
            WHEN Age BETWEEN 25 AND 34 THEN '25-34'
            WHEN Age BETWEEN 35 AND 44 THEN '35-44'
            WHEN Age BETWEEN 45 AND 54 THEN '45-54'
            WHEN Age BETWEEN 55 AND 110 THEN '55+'
            ELSE 'Unknown'
        END AS AgeGroup,
        CASE
            WHEN DurationText RLIKE  '^[0-9]{1,2}:[0-9]{2}:[0-9]{2}'
            THEN
                try_cast(split(DurationText, ':')[0] AS DOUBLE) * 3600
                +
                try_cast(split(DurationText, ':')[1] AS DOUBLE) * 60
                +
                try_cast(split(DurationText, ':')[2] AS DOUBLE
                )
            ELSE NULL
        END AS DurationSeconds
    FROM prepared)
SELECT *
FROM converted;

 SELECT
    `Duration 2`
FROM retails.broadcast.brighttv_viewership v
LIMIT 10;

----Total active viewers(Number of unique users who watched content during the period)
 SELECT
    COUNT(DISTINCT UserID0) AS TotalActiveViewers
FROM brighttv_analysis;

----Most popular channels
SELECT
    Channel,
    COUNT(*) AS TotalViews,
    COUNT(DISTINCT UserID0) AS UniqueViewers
FROM brighttv_analysis
GROUP BY Channel
ORDER BY TotalViews DESC;

---Monthly viewing trends
SELECT
    date_format(
        ViewingDate,
        'yyyy-MM'
    ) AS ViewingMonth,
    COUNT(*) AS TotalViews,
    COUNT(DISTINCT UserID0) AS ActiveViewers
FROM brighttv_analysis
GROUP BY    date_format(ViewingDate, 'yyyy-MM')
ORDER BY ViewingMonth;

SELECT  ViewingHour,
    YEAR(ViewingDate) AS ViewingYear,
    monthname(ViewingDate) AS ViewingMonth,
    COUNT(*) AS TotalSessions,
    COUNT(DISTINCT UserID0) AS ActiveViewers
   -- hour(ViewingDate) AS ViewingHour
FROM brighttv_analysis
GROUP BY
    YEAR(ViewingDate),
    monthname(ViewingDate),
   ViewingHour
ORDER BY
    ViewingYear,
    ViewingMonth;

---Viewing trends by age 
    SELECT
    AgeGroup,
    COUNT(*) AS TotalViews,
    COUNT(DISTINCT UserID0) AS UniqueViewers
FROM brighttv_analysis
GROUP BY AgeGroup
ORDER BY TotalViews DESC;

--Viewing trends by Gender
SELECT
    COALESCE(Gender, 'Unknown') AS Gender,
    COUNT(*) AS TotalViews,
    COUNT(DISTINCT UserID0) AS UniqueViewers
FROM brighttv_analysis
GROUP BY COALESCE(Gender, 'Unknown')
ORDER BY TotalViews DESC;

--Viewing activity by hour
SELECT
    ViewingHour,
    COUNT(*) AS TotalViews,
    COUNT(DISTINCT UserID0) AS UniqueViewers
FROM brighttv_analysis
GROUP BY ViewingHour
ORDER BY ViewingHour;

---Viewing activity by province
SELECT
    COALESCE(Province, 'Unknown') AS Province,
    COUNT(*) AS TotalViews,
    COUNT(DISTINCT UserID0) AS UniqueViewers
FROM brighttv_analysis
GROUP BY COALESCE(Province, 'Unknown')
ORDER BY TotalViews DESC;

---Consumption by day of the week
SELECT
    DayOfWeek,
    COUNT(*) AS TotalViews,
    COUNT(DISTINCT ViewingDate) AS DaysObserved,
    ROUND(
        COUNT(*) * 1.0 /
        COUNT(DISTINCT ViewingDate),
        2
    ) AS AverageViewsPerDay
FROM brighttv_analysis
GROUP BY DayOfWeek
ORDER BY AverageViewsPerDay ASC;

---Channels that perform best on quieter days
WITH daily_consumption AS (
    SELECT
        DayOfWeek,
        COUNT(*) * 1.0 /
        COUNT(DISTINCT ViewingDate)
            AS AverageViewsPerDay
 FROM brighttv_analysis
    GROUP BY DayOfWeek
),
low_days AS (
    SELECT DayOfWeek
    FROM daily_consumption
    ORDER BY AverageViewsPerDay ASC
    LIMIT 2
)
SELECT
    b.DayOfWeek,
    b.Channel,
    COUNT(*) AS TotalViews,
    COUNT(DISTINCT b.UserID0) AS UniqueViewers
FROM brighttv_analysis b
INNER JOIN low_days l
    ON b.DayOfWeek = l.DayOfWeek
GROUP BY
    b.DayOfWeek,
    b.Channel
ORDER BY
    b.DayOfWeek,
    TotalViews DESC;

    ----Consumption by day of the week
    SELECT
    DayOfWeek,
    dayofweek(
        SASTDateTime
    ) AS WeekdayNumber,
    COUNT(*) AS TotalSessions,
    COUNT(DISTINCT ViewingDate) AS DaysObserved,
    ROUND(
        SUM(DurationSeconds) / 3600.0,
        2
    ) AS TotalViewingHours,
    ROUND(
        SUM(DurationSeconds) / 3600.0
        / NULLIF(COUNT(DISTINCT ViewingDate), 0),
        2
    ) AS AverageHoursPerDay
    FROM brighttv_analysis
GROUP BY
    DayOfWeek,
    dayofweek(SASTDateTime)
ORDER BY
    AverageHoursPerDay ASC;

    -------Most viewing channels per time interval
    SELECT
    Channel,
    COUNT(*) AS Total_Sessions,
    ROUND(AVG(DurationSeconds) / 60.0,
        2) AS Average_Viewing_Minutes
FROM brighttv_analysis
WHERE DurationSeconds IS NOT NULL
GROUP BY Channel
ORDER BY Average_Viewing_Minutes DESC;

-------------Channel preferences by age group
SELECT
    AgeGroup,
    Channel AS Channel,
    COUNT(*) AS Total_Sessions,
    COUNT(DISTINCT UserID0) AS Unique_Viewers,
    ROUND(
        SUM(DurationSeconds) / 3600.0,
        2
    ) AS Viewing_Hours
FROM brighttv_analysis
GROUP BY
    AgeGroup,
    Channel
ORDER BY
    AgeGroup,
    Viewing_Hours DESC;

    -------Identify viewers with low activity
SELECT
    UserID0,
    COUNT(*) AS Total_Sessions,
    COUNT(DISTINCT Channel) AS Channels_Watched,
    ROUND(
        SUM(DurationSeconds) / 60.0,
        2
    ) AS Total_Viewing_Minutes
FROM brighttv_analysis
GROUP BY UserID0
HAVING COUNT(*) <= 2
ORDER BY
    Total_Sessions ASC,
    Total_Viewing_Minutes ASC;
    
  
   
    ---------------Identify users with no viewing activity
SELECT
    p.UserID,
    CASE
        WHEN try_cast(p.Age AS INT) BETWEEN 1 AND 17 THEN 'Under 18'
        WHEN try_cast(p.Age AS INT) BETWEEN 18 AND 24 THEN '18-24'
        WHEN try_cast(p.Age AS INT) BETWEEN 25 AND 34 THEN '25-34'
        WHEN try_cast(p.Age AS INT) BETWEEN 35 AND 44 THEN '35-44'
        WHEN try_cast(p.Age AS INT) BETWEEN 45 AND 54 THEN '45-54'
        WHEN try_cast(p.Age AS INT) BETWEEN 55 AND 110 THEN '55+'
        ELSE 'Unknown'
    END AS AgeGroup,
    p.Gender,
    p.Province
FROM retails.broadcast.brighttv_user_profiles p
LEFT JOIN brighttv_analysis b
    ON p.UserID = b.UserID0
WHERE b.UserID0 IS NULL;


---final combined query
SELECT
    UserID0,
    Channel,
    SASTDateTime,
    ViewingDate,
    ViewingHour,
    DayOfWeek,
    DurationSeconds,
    Age,
    AgeGroup,
    Gender,
    Race,
    Province
FROM brighttv_analysis;
