-- FDA Drug Shortage Analysis
-- Database: SQLite, table: drugshortages (FDA drug shortage listings)
-- Question: which therapeutic categories have the most drugs currently in shortage?

-- ============================================================
-- 1. CLEANING
-- ============================================================

-- Remove the one trailing junk row with no Status (1578 -> 1577 rows)
DELETE FROM drugshortages WHERE "Status" IS NULL;

-- Dates are stored as MM/DD/YYYY text, which sorts wrongly.
-- Add a new column and rebuild each date as YYYY-MM-DD.
ALTER TABLE drugshortages ADD COLUMN posting_date TEXT;

UPDATE drugshortages
SET posting_date = SUBSTR("Initial Posting Date", 7, 4) || '-' ||
                   SUBSTR("Initial Posting Date", 1, 2) || '-' ||
                   SUBSTR("Initial Posting Date", 4, 2);

-- ============================================================
-- 2. CHECKS
-- ============================================================

-- Total listings (expected: 1577). One row is one product form, not one drug.
SELECT COUNT(*) AS total_rows FROM drugshortages;

-- Distinct drugs (expected: 224)
SELECT COUNT(DISTINCT "Generic Name") AS distinct_drugs FROM drugshortages;

-- Listings by status
SELECT "Status", COUNT(*) AS listings
FROM drugshortages
GROUP BY "Status";

-- Distinct drugs currently in shortage (expected: 69)
SELECT COUNT(DISTINCT "Generic Name") AS current_drugs
FROM drugshortages
WHERE "Status" = 'Current';

-- ============================================================
-- 3. ANALYSIS: current shortages by therapeutic category
-- ============================================================
-- Category cells hold several tags separated by semicolons, so LIKE is used
-- and a drug can count toward more than one category.

SELECT 'Anesthesia' AS category, COUNT(DISTINCT "Generic Name") AS drugs
FROM drugshortages
WHERE "Status" = 'Current' AND "Therapeutic Category" LIKE '%Anesthesia%'
UNION ALL
SELECT 'Analgesia/Addiction' AS category, COUNT(DISTINCT "Generic Name") AS drugs
FROM drugshortages
WHERE "Status" = 'Current' AND "Therapeutic Category" LIKE '%Analgesia/Addiction%'
UNION ALL
SELECT 'Gastroenterology' AS category, COUNT(DISTINCT "Generic Name") AS drugs
FROM drugshortages
WHERE "Status" = 'Current' AND "Therapeutic Category" LIKE '%Gastroenterology%'
UNION ALL
SELECT 'Cardiovascular' AS category, COUNT(DISTINCT "Generic Name") AS drugs
FROM drugshortages
WHERE "Status" = 'Current' AND "Therapeutic Category" LIKE '%Cardiovascular%'
UNION ALL
SELECT 'Endocrinology/Metabolism' AS category, COUNT(DISTINCT "Generic Name") AS drugs
FROM drugshortages
WHERE "Status" = 'Current' AND "Therapeutic Category" LIKE '%Endocrinology/Metabolism%'
UNION ALL
SELECT 'Oncology' AS category, COUNT(DISTINCT "Generic Name") AS drugs
FROM drugshortages
WHERE "Status" = 'Current' AND "Therapeutic Category" LIKE '%Oncology%'
UNION ALL
SELECT 'Anti-Infective' AS category, COUNT(DISTINCT "Generic Name") AS drugs
FROM drugshortages
WHERE "Status" = 'Current' AND "Therapeutic Category" LIKE '%Anti-Infective%'
UNION ALL
SELECT 'Neurology' AS category, COUNT(DISTINCT "Generic Name") AS drugs
FROM drugshortages
WHERE "Status" = 'Current' AND "Therapeutic Category" LIKE '%Neurology%'
UNION ALL
SELECT 'Psychiatry' AS category, COUNT(DISTINCT "Generic Name") AS drugs
FROM drugshortages
WHERE "Status" = 'Current' AND "Therapeutic Category" LIKE '%Psychiatry%'
UNION ALL
SELECT 'Rheumatology' AS category, COUNT(DISTINCT "Generic Name") AS drugs
FROM drugshortages
WHERE "Status" = 'Current' AND "Therapeutic Category" LIKE '%Rheumatology%'
UNION ALL
SELECT 'Hematology' AS category, COUNT(DISTINCT "Generic Name") AS drugs
FROM drugshortages
WHERE "Status" = 'Current' AND "Therapeutic Category" LIKE '%Hematology%'
ORDER BY drugs DESC;