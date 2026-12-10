## SQL Practice: Anaesthesia Cases Database
Core SQL queries written on a fictional hospital anaesthesia dataset, with every result checked against an Excel dashboard I built from the same data.
**Author:** Ivy Odoemenam | [LinkedIn](https://www.linkedin.com/in/ivy-o-97107b181/)

## What this is
I built an Excel reporting tool for an anaesthesia department. Here I answer the same questions in SQL and check that the two agree: 420 cases, a 10.0% complication rate, a 17.9% emergency share and an average duration of 88.5 minutes.
All data is fictional. No real patients or hospital records are used.

## The data
One table, `cases`, with 420 fictional cases from April to September 2026.
|Column|	Meaning|
|------|---------|
|CaseID	| Unique case number (A0001 to A0420) |
|Date |	Date of the case, as text in `YYYY-MM-DD` format |
|Specialty |	Surgical specialty (8 values) |
|Urgency	| Elective, Urgent or Emergency |
|ASA	| ASA physical status grade, 1 to 5 |
|AnaesthesiaType |	General, Spinal, Epidural, Regional block, Sedation or Local |
|AnaesthetistID |	Anonymous code, ANA-01 to ANA-08 |
|DurationMin	| Duration in minutes |
|Complication |	A complication type, or the text `None` |
|Outcome |	Ward, Day case home, HDU or ICU |
|AgeGroup |	0-17, 18-39, 40-64 or 65+ |

The data is in `data/Anaesthesia_FakeData_ISO.csv`. Dates use `YYYY-MM-DD` because SQLite sorts and filters dates correctly only in that format.

## Files
|File	| What it covers |
|-----|----------------|
|`week4_l1.sql`	| `SELECT`, `WHERE`, `AND`, `IN`, `BETWEEN`, `COUNT(*)` (eight counting questions)|
|`week4_l2.sql` |	`DISTINCT`, `GROUP BY`, `ORDER BY`, `HAVING`, `LIMIT`, `AVG`, `ROUND`, `strftime` for months, and conditional counts with `CASE WHEN` (complication rate, emergency share, ICU admission rate)|
|`week4_build.sql` |	A headline-figures query that reconciles with the Excel dashboard, outcome mix using a subquery, two-level grouping (specialty by urgency), and four data quality checks |
Each query has a comment saying what it answers and what result to expect.

## How to run it
Install [DB Browser for SQLite](https://sqlitebrowser.org).
Create a new database, then File, Import, Table from CSV file and import `Anaesthesia_FakeData_ISO.csv` as a table called `cases`.
Open the Execute SQL tab, open a `.sql` file, and run the queries.

## What I checked
**Reconciliation with Excel:** The SQL headline figures match the Excel dashboard exactly.
**Data quality checks:** Four queries look for duplicate case IDs, missing specialties, impossible durations and ASA grades outside 1 to 5. All return no rows.
**Small groups.** When I compared durations by specialty and urgency, I looked at case counts beside the averages. One gap was based on only two cases, so I did not treat it as a finding.

## What I learned
Whole-number division truncates in SQLite. My first average duration came out as 88.0 instead of 88.5 because I divided one whole number by another. Using `AVG()`, or multiplying by `1.0`, fixes it.
`WHERE` filters rows and `HAVING` filters groups. Counts do not exist until after grouping, so conditions on counts go in `HAVING`.
A subquery supplies a total that each group can be divided by, as in the outcome mix percentages.
A check that returns nothing should itself be tested. I made sure each check could find a problem before trusting an empty result.

## Tools
SQL (SQLite), DB Browser for SQLite
