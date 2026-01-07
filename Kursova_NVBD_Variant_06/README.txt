Polyclinic Database System (OLTP + OLAP)
Курсовий проєкт з розробки комплексної інформаційної системи для поліклініки. Проєкт включає проектування реляційної бази даних, генерацію великих обсягів тестових даних, ETL-процеси та побудову аналітичного куба (OLAP).
Про проєкт
Система призначена для автоматизації обліку пацієнтів, лікарів, візитів та призначень, а також для проведення фінансового та статистичного аналізу діяльності медичного закладу.
Ключові показники:
500,000+ записів у таблиці фактів (Візити).
100,000 пацієнтів.
Реалізована історичність даних за 3 роки.
Технологічний стек
DBMS: Microsoft SQL Server 2019/2022.
Database Design: Crow’s Foot Notation.
ETL: SQL Server Integration Services (SSIS).
Analytics: SQL Server Analysis Services (SSAS) Multidimensional.
Query Language: SQL, MDX.
Архітектура
1. Операційна база даних (OLTP)
База даних спроектована у третій нормальній формі (3NF).
Основні сутності: Patients, Doctors, Visits, Prescriptions, Diseases.
Безпека даних:
Реалізовано тригер аудиту trg_Visits_Audit_Update для відстеження змін вартості послуг.
Використано збережену процедуру sp_RegisterVisit для безпечної вставки даних.
2. Сховище даних (Data Warehouse)
Спроектовано за схемою "Зірка" (Star Schema) для оптимізації аналітичних запитів.
Fact Table: FactVisits (Центральна таблиця подій).
Dimension Tables: DimDoctor, DimPatient, DimDate, DimDisease.
Перевага: Мінімізація операцій JOIN та прискорення роботи звітів у Power BI / Excel.
Аналітика (SSAS Cube)
Реалізовано OLAP-куб з наступними можливостями:
KPI: Аналіз доходів (Total Revenue), кількості візитів.
Time Intelligence: Розрахунок показників у порівнянні з минулим роком (Year-Over-Year) за допомогою MDX:

SQL

-- Приклад логіки MDX для розрахунку минулого року
(ParallelPeriod([Dim Date].[Year], 1, [CurrentDate]), [Measures].[Revenue])
Ієрархії: Рік -> Квартал -> Місяць -> День, Спеціалізація -> Лікар.

Як запустити проєкт
Крок 1: База даних
Відкрийте SSMS.
Запустіть скрипт data_generation.sql для створення структури.
(Опціонально) Запустіть скрипт Data_Generation.sql для наповнення бази тестовими даними (500k рядків).
Крок 2: Тригери та процедури
Виконайте скрипти з папки Database/:
CREATE_TRIGGERS.sql
CREATE_PROCEDURES.sql
Крок 3: Аналітика
Відкрийте файл рішення .sln у Visual Studio.
Розгорніть проєкт SSAS на локальному сервері Analysis Services.
Підключіться через Excel або Power BI для перегляду звітів.