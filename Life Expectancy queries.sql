-- 1.	What are the key patterns and variations in life expectancy across countries from 2000–2015?
SELECT Country, Year, Life_expectancy
FROM life_expectancy
WHERE Year BETWEEN 2000 AND 2015
ORDER BY Country, Year;

-- 2.	Which countries consistently maintain a high life expectancy, and which remain low?
SELECT Country,
       AVG(Life_expectancy) AS Avg_LifeExp
FROM life_expectancy
GROUP BY Country
ORDER BY Avg_LifeExp DESC;

-- 3.	How do adult mortality rates influence life expectancy?
SELECT Country, Year, Life_expectancy, Adult_mortality
FROM life_expectancy
ORDER BY Adult_mortality DESC;

-- 4.	How does the prevalence of HIV/AIDS impact life expectancy across countries?
SELECT 
    country,
    year,
    life_expectancy,
    `hiv/aids`
FROM life_expectancy
ORDER BY `hiv/aids` DESC;

--5. To what extent do immunization rates (Polio, Diphtheria, Hepatitis B) predict life expectancy?
SELECT Country, Year, Life_expectancy, Polio, Diphtheria, Hepatitis_B
FROM life_expectancy;

-- 6.	What is the relationship between GDP per capita and life expectancy?
SELECT Country, Year, Life_expectancy, GDP
FROM life_expectancy
ORDER BY GDP DESC;

-- 7.	How does the income composition index relate to life expectancy?
SELECT Country, Year, Life_expectancy, Income_composition_of_resources
FROM life_expectancy;

-- 8.	How does schooling influence long-term health outcomes?
SELECT Country, Year, Life_expectancy, Schooling
FROM life_expectancy
ORDER BY Schooling DESC;

-- 9.	Do countries with higher health expenditure experience higher life expectancy?
SELECT Country, Year, Life_expectancy, Total_expenditure
FROM life_expectancy;

-- 10.	Is the percentage of GDP spent on health a significant predictor of life expectancy?
SELECT Country, Year, Life_expectancy, Total_expenditure AS Health_Spending_GDP
FROM life_expectancy;

-- 11.	What role do infant deaths and under-five deaths play in determining national life expectancy?
SELECT Country, Year, Life_expectancy, Infant_deaths, Under_five_deaths
FROM life_expectancy
ORDER BY Infant_deaths DESC;

-- 12.	How does child malnutrition (thinness indicators) correlate with life expectancy?
SELECT 
    country,
    year,
    life_expectancy,
    thinness__1_19_years,
    thinness_5_9_years
FROM life_expectancy;

-- 13.	What are the differences in life expectancy between developed vs developing nations?
SELECT Status, AVG(Life_expectancy) AS Avg_LifeExp
FROM life_expectancy
GROUP BY Status;

-- 14.	Are developing countries showing significant progress during 2000–2015?
SELECT Country,
       MIN(Life_expectancy) AS Earliest,
       MAX(Life_expectancy) AS Latest,
       (MAX(Life_expectancy) - MIN(Life_expectancy)) AS Improvement
FROM life_expectancy
WHERE Status = 'Developing'
GROUP BY Country
ORDER BY Improvement DESC;

-- 15.	Which countries are improving rapidly in life expectancy?
SELECT Country,
       (MAX(Life_expectancy) - MIN(Life_expectancy)) AS Improvement
FROM life_expectancy
GROUP BY Country
ORDER BY Improvement DESC;

-- 16.	Which countries show warning signs (declining or stagnating life expectancy)?
SELECT Country,
       (MAX(Life_expectancy) - MIN(Life_expectancy)) AS Change
FROM life_expectancy
GROUP BY Country
HAVING Change <= 0
ORDER BY Change ASC;

-- 17.	Which nations have the highest burden of disease (HIV, measles) and how does it relate to life expectancy?
SELECT 
    country,
    year,
    life_expectancy,
    `hiv/aids`,
    measles
FROM life_expectancy
ORDER BY `hiv/aids` DESC, measles DESC;

-- 18.	Based on past trends, which countries are likely to experience continuous improvement?
SELECT Country,
       (MAX(Life_expectancy) - MIN(Life_expectancy)) AS Trend
FROM life_expectancy
GROUP BY Country
HAVING Trend > 0
ORDER BY Trend DESC;

-- 19.	Which countries could potentially fall behind if current patterns continue?
SELECT Country,
       (MAX(Life_expectancy) - MIN(Life_expectancy)) AS Trend
FROM life_expectancy
GROUP BY Country
HAVING Trend < 5  -- small improvement
ORDER BY Trend ASC;

-- 20.	What combination of factors (GDP, schooling, vaccinations, health expenditure) gives the strongest model for predicting life expectancy?
SELECT Country, Year, Life_expectancy,
       GDP,
       Schooling,
       Income_composition_of_resources,
       Polio, Diphtheria, Hepatitis_B,
       Total_expenditure
FROM life_expectancy
ORDER BY Life_expectancy DESC;


-- 21. Which diseases (measles, polio, hepatitis B, HIV/AIDS) appear to have the strongest impact on life expectancy?

WITH hiv_q AS (
  SELECT `hiv/aids`,
         NTILE(4) OVER (ORDER BY `hiv/aids`) AS hiv_quartile,
         country, year, life_expectancy
  FROM life_expectancy
),
measles_q AS (
  SELECT measles,
         NTILE(4) OVER (ORDER BY measles) AS measles_quartile,
         country, year, life_expectancy
  FROM life_expectancy
),
polio_q AS (
  SELECT polio,
         NTILE(4) OVER (ORDER BY polio) AS polio_quartile,
         country, year, life_expectancy
  FROM life_expectancy
),
hep_q AS (
  SELECT hepatitis_b,
         NTILE(4) OVER (ORDER BY hepatitis_b) AS hep_quartile,
         country, year, life_expectancy
  FROM life_expectancy
)
SELECT 'hiv' AS metric, hiv_quartile AS bucket, AVG(life_expectancy) AS avg_life_exp
FROM hiv_q GROUP BY hiv_quartile
UNION ALL
SELECT 'measles', measles_quartile, AVG(life_expectancy)
FROM measles_q GROUP BY measles_quartile
UNION ALL
SELECT 'polio', polio_quartile, AVG(life_expectancy)
FROM polio_q GROUP BY polio_quartile
UNION ALL
SELECT 'hepatitis_b', hep_quartile, AVG(life_expectancy)
FROM hep_q GROUP BY hep_quartile
ORDER BY metric, bucket;

--22. Are developing countries showing improvements in life expectancy compared to developed countries?
SELECT status,
       year,
       AVG(life_expectancy) AS avg_life_exp,
       COUNT(*) AS n_obs
FROM life_expectancy
GROUP BY status, year
ORDER BY status, year;

Select Country, Life_expectancy from life_expectancy
Order by Life_expectancy DESC
Limit 10
