##BrightTV Viewership Analysis

Tools Used: Microsoft Excel, Databricks SQL, Miro, Data Visualisation and PowerPoint

1. Project Overview
The BrightTV Viewership Analysis project focuses on analysing customer viewing behaviour to identify trends, content preferences and opportunities to improve audience engagement.
The project uses two datasets, Viewership and User Profiles, containing information about television viewing activities and customer demographics.
The main objective is to understand how customers consume BrightTV content, identify factors associated with viewing behaviour and provide data-driven recommendations to improve customer engagement and support subscriber growth.
The analysis covers viewing activity from January to March 2016.

3. Business Objectives
The project aims to answer four key business questions:
User and Usage Trends: What are the main viewing patterns and trends among BrightTV users?
Content Consumption Factors: How do age, gender, geographical location and viewing times relate to content consumption?
Low-Consumption Days: Which days experience lower viewing activity, and what content could be recommended to improve engagement?
Subscriber Growth: What strategies could BrightTV implement to attract and retain subscribers?


5. Dataset Description
The analysis uses two datasets.
Dataset 1: Viewership
The Viewership dataset contains 10,000 records of customer viewing activities.
The dataset includes the following fields:
UserID: Unique customer identifier.
Channel2: Television channel watched.
RecordDate2: Date and time of viewing.
Duration 2: Viewing duration.
userid: Secondary user identifier.
Dataset 2: User Profiles
The User Profiles dataset contains 5,375 customer records.
The dataset includes:
UserID: Unique customer identifier.
Name: Customer first name.
Surname: Customer surname.
Gender: Customer gender.
Age: Customer age.
Province: Customer geographical location.
Email: Customer email address.
Social Media Handle: Customer social media information.
Both datasets were combined using the common field UserID.


7. Tools and Technologies
The following tools were used throughout the project:
Microsoft Excel: Used for initial data exploration, data cleaning and dashboard development.
Databricks SQL: Used for data transformation, integration, querying and analysis.
SQL: Used to retrieve, filter, aggregate and analyse customer viewing records.
Miro: Used to plan and visualise the data analytics workflow.
Microsoft PowerPoint: Used to present analytical findings and business recommendations.


9. Data Cleaning and Preparation
Data cleaning was performed to improve the quality, consistency and reliability of the datasets.
The following activities were completed:
1. Duplicate Removal
Identified and removed five duplicate viewing records to prevent unnecessary duplication in the analysis.
2. Missing Values
Identified missing information in customer profiles and handled incomplete demographic records appropriately.
3. Age Validation
Invalid ages were treated as missing values rather than assigning incorrect ages.
Customers were categorised into the following age groups:
Under 18
18–24
25–34
35–44
45–54
55+
Unknown
4. Data Standardisation
Standardised selected demographic fields to ensure consistent formatting and reporting.


6. Date and Time Conversion
Converted viewing timestamps from Coordinated Universal Time (UTC) to South African Standard Time (UTC+2).


8. Viewing Duration Conversion
Converted viewing duration into seconds to support calculations of total viewing minutes, viewing hours and average session duration.


8. Data Integration
Joined the Viewership and User Profiles datasets using UserID to create a consolidated analytical dataset.
Data Cleaning Results
Original viewing records: 10,000
Duplicate records removed: 5
Cleaned viewing records: 9,995
Customer profiles: 5,375
Final combined viewing records: 9,995
The original datasets were preserved.


10. SQL Data Analysis
Databricks SQL was used to analyse customer viewing behaviour and answer the four business questions.
The analysis included:
Total active viewers
Total viewing sessions
Total viewing duration
Most popular television channels
Monthly viewing trends
Viewing patterns by age group
Viewing patterns by gender
Geographic viewing patterns
Peak viewing hours
Low-consumption days
Customer engagement opportunities

11.Project Outcome
The BrightTV Viewership Analysis project demonstrates the practical application of data analytics techniques to transform raw data into meaningful business insights.
Through data cleaning, SQL analysis and data visualisation, the project identified customer viewing patterns, content preferences and potential opportunities to improve audience engagement.
The analytical findings were presented through an executive dashboard and business recommendations to support informed decision-making.
The project demonstrates an end-to-end data analytics workflow, from business problem identification and data preparation to analytical reporting and strategic recommendations.

 ##Skills Demonstrated
SQL Querying
Databricks
Microsoft Excel
Data Cleaning
Data Transformation
Data Integration
Exploratory Data Analysis
Data Visualisation
Dashboard Development
Business Intelligence
Analytical Thinking
Problem-Solving
Data Storytelling
Business Recommendations
