DROP TABLE IF EXISTS employee_wellbeing_clean;

CREATE TABLE employee_wellbeing_clean (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    employee_id TEXT,
    age INTEGER,
    gender TEXT,
    job_role TEXT,
    industry TEXT,
    years_of_experience INTEGER,
    work_location TEXT,
    hours_worked_per_week INTEGER,
    number_of_virtual_meetings INTEGER,
    work_life_balance_rating INTEGER,
    stress_level TEXT,
    mental_health_condition TEXT,
    access_to_mental_health_resources TEXT,
    productivity_change TEXT,
    social_isolation_rating INTEGER,
    satisfaction_with_remote_work INTEGER,
    company_support_for_remote_work INTEGER,
    physical_activity TEXT,
    sleep_quality TEXT,
    region TEXT
);


INSERT INTO employee_wellbeing_clean (
    employee_id,
    age,
    gender,
    job_role,
    industry,
    years_of_experience,
    work_location,
    hours_worked_per_week,
    number_of_virtual_meetings,
    work_life_balance_rating,
    stress_level,
    mental_health_condition,
    access_to_mental_health_resources,
    productivity_change,
    social_isolation_rating,
    satisfaction_with_remote_work,
    company_support_for_remote_work,
    physical_activity,
    sleep_quality,
    region
)
SELECT
    Employee_ID,
    CAST(Age AS INTEGER),
    Gender,
    Job_Role,
    Industry,
    CAST(Years_of_Experience AS INTEGER),
    Work_Location,
    CAST(Hours_Worked_Per_Week AS INTEGER),
    CAST(Number_of_Virtual_Meetings AS INTEGER),
    CAST(Work_Life_Balance_Rating AS INTEGER),
    Stress_Level,
    Mental_Health_Condition,
    Access_to_Mental_Health_Resources,
    Productivity_Change,
    CAST(Social_Isolation_Rating AS INTEGER),
    CAST(Satisfaction_with_Remote_Work AS INTEGER),
    CAST(Company_Support_for_Remote_Work AS INTEGER),
    Physical_Activity,
    Sleep_Quality,
    Region
FROM raw_employee_wellbeing;



SELECT COUNT(*) FROM employee_wellbeing_clean;


SELECT employee_id, COUNT(*)
FROM employee_wellbeing_clean
GROUP BY employee_id
HAVING COUNT(*) > 1;


SELECT stress_level, COUNT(*) 
FROM employee_wellbeing_clean
GROUP BY stress_level;

SELECT work_location, stress_level, COUNT(*) 
FROM employee_wellbeing_clean
GROUP BY work_location, stress_level;

SELECT sleep_quality, stress_level, COUNT(*) 
FROM employee_wellbeing_clean
GROUP BY sleep_quality, stress_level;

--

SELECT DISTINCT Stress_Level FROM raw_employee_wellbeing;

SELECT DISTINCT Employee_ID FROM raw_employee_wellbeing;

SELECT * FROM employee_wellbeing_clean LIMIT 10;