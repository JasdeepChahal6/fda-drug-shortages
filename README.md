# FDA Drug Shortage Analysis

Which therapeutic categories have the most drugs currently in shortage?

**Tools:** SQL (SQLite), Excel, Tableau Public
**Interactive chart:** [View on Tableau Public](https://public.tableau.com/views/shortages_by_category/Sheet1)

## Data

Public FDA drug shortage listings: 1,577 rows, 224 distinct drugs, 69 of them currently in shortage. One row is one product form, not one drug, so all counts of drugs use `COUNT(DISTINCT "Generic Name")`.

## Method

1. **Cleaned the data.** The CSV had a blank first line that broke the column headers, so I removed it and re-imported. I deleted one trailing junk row with no Status, which took the table from 1,578 to 1,577 rows.
2. **Fixed dates.** Dates were stored as MM/DD/YYYY text, which sorts incorrectly. I rebuilt them as YYYY-MM-DD in a new `posting_date` column.
3. **Counted distinct drugs.** Because each drug can have several listings, I counted distinct generic names instead of rows.
4. **Handled categories.** A listing can carry several therapeutic categories separated by semicolons, so I matched each category with `LIKE` and counted a drug under every category it mentions.
5. **Validated in Excel.** I reproduced key counts independently in Excel and they matched the SQL results.
6. **Charted in Tableau.** I exported the category counts and built a sorted bar chart in Tableau Public.

All queries are in [`sql/analysis.sql`](sql/analysis.sql).

## Finding

Current shortages are spread across many categories rather than concentrated in one. Anesthesia, Analgesia/Addiction, and Gastroenterology are tied at 10 drugs each, followed by Cardiovascular and Endocrinology/Metabolism at 9. Because drugs with several categories count toward each one, the differences between the top categories are small and should not be over-read.

## Limitations

- **Overlapping categories.** A drug can appear in more than one category, so the category counts add up to more than 69.
- **Survivorship.** Only 59 listings are Resolved, so older years show mostly shortages that are still listed. Trends over time would be misleading.
- **Partial year.** 2026 is not a full year.
- **Some categories not counted.** The query covers 11 categories, and others, such as Antiviral, are not included.
- **Posting dates cluster.** Some early dates look like bulk loads rather than real events.

## Files

- `data/drugshortages.csv`: cleaned source data
- `data/current_drugs_by_category.csv`: category counts used for the chart
- `sql/analysis.sql`: cleaning, checks, and analysis queries
