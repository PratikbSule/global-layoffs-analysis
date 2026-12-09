-- Explore dataset structure
SELECT *
FROM layoffs;

SELECT COUNT(*)
FROM layoffs;

DESCRIBE layoffs;

-- Create staging table
CREATE TABLE layoffs_staging
LIKE layoffs;

INSERT INTO layoffs_staging
SELECT *
FROM layoffs;

-- Remove duplicate rows using ROW_NUMBER()
CREATE TABLE layoffs_staging2 AS
SELECT *,
       ROW_NUMBER() OVER(
           PARTITION BY company,
                        location,
                        industry,
                        total_laid_off,
                        percentage_laid_off,
                        date,
                        stage,
                        country,
                        funds_raised_millions
           ORDER BY company
       ) AS row_num
FROM layoffs_staging;

SELECT *
FROM layoffs_staging2
WHERE row_num > 1;

DELETE
FROM layoffs_staging2
WHERE row_num > 1;

-- Standardize company names
SELECT company,
       LENGTH(company) AS original_length,
       LENGTH(TRIM(company)) AS trimmed_length
FROM layoffs_staging2
WHERE company <> TRIM(company);

UPDATE layoffs_staging2
SET company = TRIM(company);

-- Standardize industry values and backfill missing values by company
SELECT DISTINCT industry
FROM layoffs_staging2
WHERE industry LIKE 'Crypto%';

UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry IN ('Crypto Currency', 'CryptoCurrency');

SELECT *
FROM layoffs_staging2
WHERE industry IS NULL
   OR industry = '';

UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
    ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE (t1.industry IS NULL OR t1.industry = '')
  AND t2.industry IS NOT NULL
  AND t2.industry <> '';

-- Check country values
SELECT DISTINCT country
FROM layoffs_staging2
ORDER BY country;

SELECT DISTINCT country
FROM layoffs_staging2
WHERE country LIKE 'United States%';

-- Convert date column from TEXT to DATE
SELECT date,
       STR_TO_DATE(date, '%m/%d/%Y') AS converted_date
FROM layoffs_staging2
LIMIT 10;

UPDATE layoffs_staging2
SET date = STR_TO_DATE(date, '%m/%d/%Y');

ALTER TABLE layoffs_staging2
MODIFY COLUMN date DATE;

-- Audit NULLs and drop rows with no layoff counts
SELECT
    SUM(CASE WHEN company IS NULL THEN 1 ELSE 0 END) AS company_nulls,
    SUM(CASE WHEN location IS NULL THEN 1 ELSE 0 END) AS location_nulls,
    SUM(CASE WHEN industry IS NULL THEN 1 ELSE 0 END) AS industry_nulls,
    SUM(CASE WHEN total_laid_off IS NULL THEN 1 ELSE 0 END) AS total_laid_off_nulls,
    SUM(CASE WHEN percentage_laid_off IS NULL THEN 1 ELSE 0 END) AS percentage_laid_off_nulls,
    SUM(CASE WHEN date IS NULL THEN 1 ELSE 0 END) AS date_nulls,
    SUM(CASE WHEN stage IS NULL THEN 1 ELSE 0 END) AS stage_nulls,
    SUM(CASE WHEN country IS NULL THEN 1 ELSE 0 END) AS country_nulls,
    SUM(CASE WHEN funds_raised_millions IS NULL THEN 1 ELSE 0 END) AS funds_raised_nulls
FROM layoffs_staging2;

DELETE
FROM layoffs_staging2
WHERE total_laid_off IS NULL
  AND percentage_laid_off IS NULL;

SELECT COUNT(*)
FROM layoffs_staging2;

SELECT *
FROM layoffs_staging2;