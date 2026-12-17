
USE weather_analysis;
SHOW DATABASES;
CREATE TABLE weather_data (
    weather_datetime DATETIME,
    temperature DECIMAL(5,2),
    humidity DECIMAL(5,2),
    rainfall DECIMAL(6,3),
    wind_speed DECIMAL(5,2)
);
SHOW TABLES;
DESCRIBE weather_data;
USE weather_analysis;

SELECT COUNT(*)
FROM coimbatore_weather_cleaned;
SELECT *
FROM coimbatore_weather_cleaned
LIMIT 10;
SELECT
    ROUND(AVG(temperature), 2) AS average_temperature,
    MIN(temperature) AS minimum_temperature,
    MAX(temperature) AS maximum_temperature
FROM coimbatore_weather_cleaned;
SELECT
    ROUND(AVG(humidity), 2) AS avg_humidity,
    MIN(humidity) AS min_humidity,
    MAX(humidity) AS max_humidity,

    ROUND(AVG(rainfall), 4) AS avg_rainfall,
    MIN(rainfall) AS min_rainfall,
    MAX(rainfall) AS max_rainfall,

    ROUND(AVG(wind_speed), 2) AS avg_wind_speed,
    MIN(wind_speed) AS min_wind_speed,
    MAX(wind_speed) AS max_wind_speed

FROM coimbatore_weather_cleaned;
SELECT
    DATE(Datatime) AS weather_data,
    ROUND(AVG(Temperature), 2) AS daily_avg_Temperature,
    MIN(Temperature) AS min_Temperature,
    MAX(Temperature) AS max_Temperature
FROM coimbatore_weather_cleaned
GROUP BY DATE(Datatime)
ORDER BY weather_data;
DESCRIBE coimbatore_weather_cleaned;
SELECT Datatime, Temperature
FROM coimbatore_weather_cleaned
LIMIT 10;
SELECT
    Datatime,
    STR_TO_DATE(Datatime, '%d-%m-%Y %H:%i') AS converted_datetime
FROM coimbatore_weather_cleaned
LIMIT 10;
SELECT
    DATE(STR_TO_DATE(Datatime, '%d-%m-%Y %H:%i')) AS weather_date,
    ROUND(AVG(Temperature), 2) AS daily_avg_temperature,
    MIN(Temperature) AS min_temperature,
    MAX(Temperature) AS max_temperature
FROM coimbatore_weather_cleaned
GROUP BY DATE(STR_TO_DATE(Datatime, '%d-%m-%Y %H:%i'))
ORDER BY weather_date;
SELECT
    MIN(Rainfall) AS min_rainfall,
    MAX(Rainfall) AS max_rainfall,
    AVG(Rainfall) AS avg_rainfall,
    COUNT(DISTINCT Rainfall) AS unique_values
FROM coimbatore_weather_cleaned;
SELECT DISTINCT Rainfall
FROM coimbatore_weather_cleaned
ORDER BY Rainfall;
SELECT
    MIN(Rainfall) AS min_rainfall,
    MAX(Rainfall) AS max_rainfall,
    AVG(Rainfall) AS avg_rainfall
FROM coimbatore_weather_cleaned;
UPDATE coimbatore_weather_cleaned
SET Rainfall = 0.1
WHERE Datatime IN (
    '06-12-2026 06:00',
    '06-12-2026 07:00',
    '06-12-2026 08:00'
);
SELECT
    Datatime,
    Rainfall
FROM coimbatore_weather_cleaned
WHERE Rainfall > 0;
SET SQL_SAFE_UPDATES = 0;
UPDATE coimbatore_weather_cleaned
SET Rainfall = 0.1
WHERE Datatime IN (
    '06-12-2026 06:00',
    '06-12-2026 07:00',
    '06-12-2026 08:00'
);
SELECT Datatime, Rainfall
FROM coimbatore_weather_cleaned
WHERE Rainfall > 0;
SELECT
    MIN(Rainfall) AS min_rainfall,
    MAX(Rainfall) AS max_rainfall,
    ROUND(AVG(Rainfall), 6) AS avg_rainfall,
    COUNT(DISTINCT Rainfall) AS unique_values
FROM coimbatore_weather_cleaned;
SET SQL_SAFE_UPDATES = 1;
SELECT
    DATE(STR_TO_DATE(Datatime, '%d-%m-%Y %H:%i')) AS weather_date,
    ROUND(AVG(Humidity), 2) AS avg_humidity,
    MIN(Humidity) AS min_humidity,
    MAX(Humidity) AS max_humidity,
    ROUND(AVG(Wind_speed), 2) AS avg_wind_speed,
    MIN(Wind_speed) AS min_wind_speed,
    MAX(Wind_speed) AS max_wind_speed
FROM coimbatore_weather_cleaned
GROUP BY DATE(STR_TO_DATE(Datatime, '%d-%m-%Y %H:%i'))
ORDER BY weather_date;
SELECT
    Datatime,
    Temperature,
    Humidity,
    Rainfall,
    Wind_speed
FROM coimbatore_weather_cleaned
ORDER BY Temperature DESC
LIMIT 10;
SELECT
    Datatime,
    Temperature,
    Humidity,
    Rainfall,
    Wind_speed
FROM coimbatore_weather_cleaned
ORDER BY Temperature ASC
LIMIT 10;
SELECT
    Datatime,
    Temperature,
    Humidity,
    Rainfall,
    Wind_speed
FROM coimbatore_weather_cleaned
WHERE Rainfall > 0
ORDER BY Rainfall DESC;
SELECT
    DATE(STR_TO_DATE(Datatime, '%d-%m-%Y %H:%i')) AS weather_date,
    ROUND(SUM(Rainfall), 3) AS total_daily_rainfall
FROM coimbatore_weather_cleaned
GROUP BY DATE(STR_TO_DATE(Datatime, '%d-%m-%Y %H:%i'))
ORDER BY weather_date;
SELECT
    ROUND(SUM(Rainfall), 3) AS total_rainfall,
    ROUND(AVG(Rainfall), 6) AS average_hourly_rainfall,
    COUNT(*) AS total_records
FROM coimbatore_weather_cleaned;
SELECT
    Datatime,
    Temperature,
    CASE
        WHEN Temperature < 22 THEN 'Cool'
        WHEN Temperature <= 27 THEN 'Moderate'
        ELSE 'Warm'
    END AS temperature_category
FROM coimbatore_weather_cleaned
ORDER BY Temperature DESC;
SELECT
    CASE
        WHEN Temperature < 22 THEN 'Cool'
        WHEN Temperature <= 27 THEN 'Moderate'
        ELSE 'Warm'
    END AS temperature_category,
    COUNT(*) AS total_hours
FROM coimbatore_weather_cleaned
GROUP BY temperature_category
ORDER BY total_hours DESC;
SELECT
    DATE(STR_TO_DATE(Datatime, '%d-%m-%Y %H:%i')) AS weather_date,
    ROUND(AVG(Temperature), 2) AS daily_avg_temperature
FROM coimbatore_weather_cleaned
GROUP BY weather_date
HAVING AVG(Temperature) > 24
ORDER BY daily_avg_temperature DESC;
SELECT
    DATE(STR_TO_DATE(Datatime, '%d-%m-%Y %H:%i')) AS weather_date,
    ROUND(AVG(Temperature), 2) AS daily_avg_temperature
FROM coimbatore_weather_cleaned
GROUP BY weather_date
ORDER BY daily_avg_temperature DESC;
SELECT
    DATE(STR_TO_DATE(Datatime, '%d-%m-%Y %H:%i')) AS weather_date,
    ROUND(AVG(Humidity), 2) AS daily_avg_humidity
FROM coimbatore_weather_cleaned
GROUP BY weather_date
HAVING AVG(Humidity) > 70
ORDER BY daily_avg_humidity DESC;
SELECT
    DATE(STR_TO_DATE(Datatime, '%d-%m-%Y %H:%i')) AS weather_date,
    ROUND(MAX(Wind_speed), 2) AS highest_wind_speed
FROM coimbatore_weather_cleaned
GROUP BY weather_date
ORDER BY highest_wind_speed DESC
LIMIT 1;
SELECT
    Datatime,
    Wind_speed,
    Temperature,
    Humidity
FROM coimbatore_weather_cleaned
ORDER BY Wind_speed DESC
LIMIT 1;
SELECT
    COUNT(*) AS rainy_hours,
    ROUND(AVG(Temperature), 2) AS avg_temperature,
    ROUND(AVG(Humidity), 2) AS avg_humidity
FROM coimbatore_weather_cleaned
WHERE Rainfall > 0;
SELECT
    CASE
        WHEN Rainfall > 0 THEN 'Rainy'
        ELSE 'No Rain'
    END AS weather_condition,
    COUNT(*) AS total_hours,
    ROUND(AVG(Temperature), 2) AS avg_temperature,
    ROUND(AVG(Humidity), 2) AS avg_humidity,
    ROUND(AVG(Wind_speed), 2) AS avg_wind_speed
FROM coimbatore_weather_cleaned
GROUP BY weather_condition;
SELECT
    Datatime,
    Temperature,
    Humidity,
    Wind_speed
FROM coimbatore_weather_cleaned
WHERE Temperature > (
    SELECT AVG(Temperature)
    FROM coimbatore_weather_cleaned
)
ORDER BY Temperature DESC;
SELECT
    COUNT(*) AS hours_above_average
FROM coimbatore_weather_cleaned
WHERE Temperature > (
    SELECT AVG(Temperature)
    FROM coimbatore_weather_cleaned
);
SELECT
    Datatime,
    Humidity,
    Temperature,
    Wind_speed
FROM coimbatore_weather_cleaned
ORDER BY Humidity DESC
LIMIT 5;
SELECT
    Datatime,
    Humidity,
    Temperature,
    Wind_speed
FROM coimbatore_weather_cleaned
ORDER BY Humidity ASC
LIMIT 5;
SELECT
    ROUND(AVG(Temperature), 2) AS avg_temperature,
    ROUND(AVG(Humidity), 2) AS avg_humidity,
    ROUND(MIN(Humidity), 2) AS minimum_humidity,
    ROUND(MAX(Humidity), 2) AS maximum_humidity
FROM coimbatore_weather_cleaned;
