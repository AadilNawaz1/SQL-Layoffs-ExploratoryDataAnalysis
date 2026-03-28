 -- Exploratory Data Analysis --
 
SELECT *
FROM job_layoffs_staging_deleting;

/* In this project, we will be exploring this project. We will start
from the basic stuff and proceed to more advanced stuff */

/*In the following query we came to know that max laid off were 12000 employees
in any specific date*/
SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM job_layoffs_staging_deleting;

/* In the following query we came to know that it was Google that had the most
employees laid off in a single day */
SELECT *
FROM job_layoffs_staging_deleting
WHERE total_laid_off = 12000;

/* In the following query: 
Just a formal check of 100% employees laid off per company*/
SELECT *
FROM job_layoffs_staging_deleting
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;

-- We checked employees laid off by each company in the following query
SELECT company, sum(total_laid_off)
FROM job_layoffs_staging_deleting
GROUP BY company
ORDER BY 2 DESC;


SELECT date(`date`) from job_layoffs_staging_deleting; -- checking date format

-- Checking minimum and maximum dates of layoffs table in the following query
SELECT MIN(`date`), MAX(`date`)
FROM job_layoffs_staging_deleting;

/*Checking the industries and corresponding sum of the laid off employees*/
SELECT industry, sum(total_laid_off)
FROM job_layoffs_staging_deleting
GROUP BY industry
ORDER BY 2 DESC;


/*Grouping by country and the sum of corresponding laid off employees */
SELECT country, sum(total_laid_off)
FROM job_layoffs_staging_deleting
GROUP BY country
ORDER BY 2 DESC;

/*Grouping by date column*/
SELECT `date`, sum(total_laid_off)
FROM job_layoffs_staging_deleting
GROUP BY `date`
ORDER BY 1 DESC;

/*Grouping by Year and sum of total laid off employees against each year*/
SELECT YEAR(`date`), sum(total_laid_off)
FROM job_layoffs_staging_deleting
GROUP BY yeaR(`date`)
ORDER BY 1 DESC;

/*Grouping by company stage*/
SELECT stage, sum(total_laid_off)
FROM job_layoffs_staging_deleting
GROUP BY stage
ORDER BY 2 DESC;

-- --------------

SELECT SUBSTRING(`date`,6,2) AS `MONTH`, SUM(total_laid_off)
FROM job_layoffs_staging_deleting
GROUP BY SUBSTRING(`date`,6,2);

SELECT SUBSTRING(`date`,1,7) AS `MONTHnYEAR`, SUM(total_laid_off)
FROM job_layoffs_staging_deleting
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTHnYEAR`
ORDER BY 1 ASC;

-- Now placing the above query inside the CTE for further operations
WITH Rolling_Total AS
(
SELECT SUBSTRING(`date`,1,7) AS `MONTHnYEAR`, SUM(total_laid_off) AS total_off
FROM job_layoffs_staging_deleting
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTHnYEAR`
ORDER BY 1 ASC
)
SELECT `MONTHnYEAR`, total_off, SUM(total_off) OVER(ORDER BY `MONTHnYEAR`) AS rolling_total
FROM Rolling_Total;
-- So we have calculated the rolling total with this query

-- ----------------------------
-- Now we want to break it by the year(so we will remove the month)
SELECT SUBSTRING(`date`,1,4) AS `YEAR`, SUM(total_laid_off)
FROM job_layoffs_staging_deleting
WHERE SUBSTRING(`date`,1,4) IS NOT NULL
GROUP BY `YEAR`
ORDER BY 1 ASC;

/* Now placing above query inside the CTE for rolling over operation per year 
grouping */
WITH rolling_total2 AS
(
SELECT SUBSTRING(`date`,1,4) AS `YEAR`, SUM(total_laid_off) as total_off
FROM job_layoffs_staging_deleting
WHERE SUBSTRING(`date`,1,4) IS NOT NULL
GROUP BY `YEAR`
ORDER BY 1 ASC
)
SELECT `YEAR`, total_off,
sum(total_off) over(order by `YEAR` ) as total_off_per_year
FROM rolling_total2;
/* The outer query can ONLY access the columns produced by the CTE. It was my error
and I resolved it :) */

-- ------------------

SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM job_layoffs_staging_deleting
GROUP BY company, YEAR(`date`)
ORDER BY company asc;

SELECT company,YEAR(`date`), SUM(total_laid_off)
FROM job_layoffs_staging_deleting
GROUP BY company, YEAR(`date`)
ORDER BY 3 desc;

WITH Company_Year(company, years, total_laid_off) AS
(
SELECT company,YEAR(`date`), SUM(total_laid_off)
FROM job_layoffs_staging_deleting
GROUP BY company, YEAR(`date`)
), Company_Year_Rank AS
(
SELECT *, dense_rank() OVER(PARTITION BY years order by total_laid_off desc) as Ranking
FROM Company_Year
WHERE years is not null
)
SELECT *
FROM Company_Year_Rank
WHERE Ranking <= 5;