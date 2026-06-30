-- Exploratory Data Analysis

SELECT *
FROM layoffs_staging2;


SELECT max(total_laid_off)
FROM layoffs_staging2;

SELECT max(percentage_laid_off)
FROM layoffs_staging2;

SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off=1
ORDER BY total_laid_off desc;

SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off=1
ORDER BY funds_raised_millions desc;

SELECT company, sum(total_laid_off)
FROM layoffs_staging2
group by company
order by 2 desc;

SELECT MIN(date), MAX(date)
FROM layoffs_staging2;


SELECT industry, sum(total_laid_off)
FROM layoffs_staging2
group by industry
order by 2 desc;

SELECT *
FROM layoffs_staging2;

SELECT country, sum(total_laid_off)
FROM layoffs_staging2
group by country
order by 2 desc;

SELECT year(date), sum(total_laid_off)
FROM layoffs_staging2
group by year(date)
order by 1 desc;

SELECT stage, sum(total_laid_off)
FROM layoffs_staging2
group by stage
order by 2 desc;

SELECT *
FROM layoffs_staging2;



SELECT substring(date, 1,7) AS 'month', sum(total_laid_off)
FROM layoffs_staging2
where SUBSTRING(date, 1, 7) IS NOT NULL
GROUP BY month
order by 1 asc;


SELECT *
FROM layoffs_staging2;

WITH Rolling_Total AS
(
SELECT substring(date, 1,7) AS 'month', sum(total_laid_off) AS total_off
FROM layoffs_staging2
where SUBSTRING(date, 1, 7) IS NOT NULL
GROUP BY month
order by 1 asc
)
SELECT Month , total_off,
 sum(total_off) over(order by month) as rolling_total
FROM Rolling_total;

SELECT country, sum(total_laid_off)
FROM layoffs_staging2
group by country
order by 2 desc;


SELECT company, year(date) ,sum(total_laid_off)
FROM layoffs_staging2
group by company, year(date)
order by  3 desc;

WITH Company_Year  (company, years, total_laid_off) As
(
SELECT company, year(date) ,sum(total_laid_off)
FROM layoffs_staging2
group by company, year(date)
order by  company, year(date)
)
SELECT *,
 dense_rank() over(partition by years order by total_laid_off desc) as Ranking
FROM Company_Year
where years is not null
order by Ranking ASC;

WITH Company_Year  (company, years, total_laid_off) As
(
SELECT company, year(date) ,sum(total_laid_off)
FROM layoffs_staging2
group by company, year(date)
order by  company, year(date)
), Company_Year_Rank As
(SELECT *,
 dense_rank() over(partition by years order by total_laid_off desc) as Ranking
FROM Company_Year
where years is not null
)
select*
FROM Company_Year_Rank
Where Ranking<= 5;







