-- Stress Level Distribution Analysis
SELECT stress_level, COUNT(*) AS count
FROM employee_wellbeing_clean
GROUP BY stress_level;

-- Stress Level by Work Location
SELECT work_location, stress_level, COUNT(*) AS count
FROM employee_wellbeing_clean
GROUP BY work_location, stress_level;

-- Sleep quality by Stress Level
SELECT sleep_quality, stress_level, COUNT(*) AS count
FROM employee_wellbeing_clean
GROUP BY sleep_quality, stress_level;

