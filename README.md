# Remote Work and Mental Health Analysis

This project explores how remote and hybrid work patterns relate to employee wellbeing, with a focus on stress levels, work–life balance, sleep quality, and social isolation. The analysis uses SQL for data preparation and exploratory analysis, followed by Python for visualisation.

## Objectives

* Examine how work location (remote, hybrid, onsite) relates to reported stress levels
* Analyse the relationship between workload, virtual meetings, and work–life balance
* Explore how sleep quality and social isolation vary across stress categories
* Produce clear, data-driven insights to support workplace wellbeing decisions

---
### Data Notes

* Stress level is a categorical variable (Low, Medium, High) and is analysed using frequency and comparative methods rather than numeric averages.
* Employee IDs are non-unique identifiers in the source data and were preserved as categorical fields.
* Findings are descriptive and do not imply causation.

### Dataset Overview
* Number of rows: 5000
* Number of columns: 20

Representation of each columns:
* `Employee_ID`: identification of an employee.
*  `Age`: age of an employee.
* `Gender`: gender specification of an employee.
* `Job_Role`: Employee's job role or position.
* `Industry`: Industry sector in which the employee works.
* `Years_of_Experience`: Number of years of work experience.
* `Work_Location`: Type of work arrangement (e.g. remote, hybrid, onsite).
* `Hours_Worked_Per_Hour`: Average number of hours worked per week.
* `Number_of_Virtual_Meeting`: Number of Virtual meeting attended within a given time period.
* `Work_Life_Balance_Rating`: Self-reported rating of work-life balance.
* `Stress_Level`: Self-reported stress level.
* `Mental_Health_Condition`: Indicates whether the employee reports having mental health condition.
* `Access_to_Mental_Health_Resources`: Indicates whether the employee has access to mental health support or resources provided by the employer.
* `Productivity_Change`: Self-reported change in productivity.
* `Social_Isolation_Rating`: Self-reported satisfication level with remote work arrangement.
* `Physical_Activity`: Self-reported frequency of physical activity.
* `Sleep_Quality`: Self-reported quality of sleep.
* `Region`:  Geographic region where the employee is based.

---
### Column Grouping
1. Demographics
* Who the employee is.
* Employee_ID
* Age
* Gender
* Job_Role
* Industry
* Years_of_Experience
* Region

2. Work Patterns
* How the employee works.
* Work_Location
* Hours_Worked_Per_Week
* Number_of_Virtual_Meetings

3. Wellbeing Indicators
* How the employee feels.
* Work_Life_Balance_Rating
* Stress_Level
* Mental_Health_Condition
* Social_Isolation_Rating
* Sleep_Quality
* Physical_Activity

4. Outcomes & Perceptions
* What the organisation ultimately cares about.
* Productivity_Change
* Satisfaction_with_Remote_Work
* Company_Support_for_Remote_Work
* Access_to_Mental_Health_Resources

---

### Data Types (for SQL Planning)

| Column                            | SQL Data Type | Notes                  |
| --------------------------------- | ------------- | ---------------------- |
| Employee_ID                       | INTEGER       | Primary key            |
| Age                               | INTEGER       | Numeric                |
| Gender                            | TEXT          | Categorical            |
| Job_Role                          | TEXT          | Categorical            |
| Industry                          | TEXT          | Categorical            |
| Years_of_Experience               | INTEGER       | Numeric                |
| Work_Location                     | TEXT          | Categorical            |
| Hours_Worked_Per_Week             | INTEGER       | Numeric                |
| Number_of_Virtual_Meetings        | INTEGER       | Numeric                |
| Work_Life_Balance_Rating          | INTEGER       | Ordinal scale          |
| Stress_Level                      | INTEGER       | Ordinal scale          |
| Mental_Health_Condition           | TEXT          | Yes/No or category     |
| Access_to_Mental_Health_Resources | TEXT          | Yes/No                 |
| Productivity_Change               | TEXT          | Categorical or ordinal |
| Social_Isolation_Rating           | INTEGER       | Ordinal scale          |
| Satisfaction_with_Remote_Work     | INTEGER       | Ordinal scale          |
| Company_Support_for_Remote_Work   | INTEGER       | Ordinal scale          |
| Physical_Activity                 | TEXT          | Frequency or level     |
| Sleep_Quality                     | INTEGER       | Ordinal scale          |
| Region                            | TEXT          | Categorical            |


