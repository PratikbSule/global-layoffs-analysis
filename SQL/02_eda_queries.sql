-- Maximum single-event layoffs recorded
SELECT MAX(total_laid_off) AS max_layoffs
FROM layoffs_staging2;

-- Companies with 100% workforce layoffs
SELECT company,
       total_laid_off,
       percentage_laid_off
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC;

-- Top companies by total layoffs
SELECT company,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY company
ORDER BY total_layoffs DESC;

-- Industries with the highest layoffs
SELECT industry,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY industry
ORDER BY total_layoffs DESC;

-- Countries with the highest layoffs
SELECT country,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
GROUP BY country
ORDER BY total_layoffs DESC;

-- Total layoffs by year
SELECT YEAR(date) AS layoff_year,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
WHERE date IS NOT NULL
GROUP BY YEAR(date)
ORDER BY layoff_year;

-- Monthly layoff trend (ordered by peak volume)
SELECT DATE_FORMAT(date, '%Y-%m') AS month,
       SUM(total_laid_off) AS total_layoffs
FROM layoffs_staging2
WHERE date IS NOT NULL
GROUP BY DATE_FORMAT(date, '%Y-%m')
ORDER BY total_layoffs DESC;

-- Top 5 companies by layoffs each year
WITH company_year AS (
    SELECT YEAR(date) AS layoff_year,
           company,
           SUM(total_laid_off) AS total_layoffs
    FROM layoffs_staging2
    WHERE date IS NOT NULL
    GROUP BY YEAR(date), company
),
company_rank AS (
    SELECT layoff_year,
           company,
           total_layoffs,
           DENSE_RANK() OVER (
               PARTITION BY layoff_year
               ORDER BY total_layoffs DESC
           ) AS ranking
    FROM company_year
)
SELECT *
FROM company_rank
WHERE ranking <= 5
ORDER BY layoff_year, ranking;

-- Rolling total layoffs by month
WITH monthly_layoffs AS (
    SELECT DATE_FORMAT(date, '%Y-%m') AS month,
           SUM(total_laid_off) AS total_layoffs
    FROM layoffs_staging2
    WHERE date IS NOT NULL
    GROUP BY DATE_FORMAT(date, '%Y-%m')
)
SELECT month,
       total_layoffs,
       SUM(total_layoffs) OVER (
           ORDER BY month
       ) AS rolling_total
FROM monthly_layoffs;