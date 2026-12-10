SELECT DISTINCT Specialty FROM cases;

SELECT Specialty, COUNT(*) AS cases FROM cases GROUP BY Specialty ORDER BY cases DESC;

SELECT Specialty, 
	COUNT(*) AS cases, 
	ROUND(AVG(DurationMin), 1) 
FROM cases 
GROUP BY Specialty 
ORDER BY cases 
DESC;

--Q4 number of cases per month
SELECT STRFTIME('%Y-%m', Date) AS month, 
	COUNT(*) AS cases 
FROM cases 
GROUP BY month 
ORDER BY month;

--Q5 Complication rate by anaesthesia type
SELECT AnaesthesiaType,
       COUNT(*) AS cases,
       SUM(CASE WHEN Complication <> 'None' THEN 1 ELSE 0 END) AS complications,
       ROUND(100.0 * SUM(CASE WHEN Complication <> 'None' THEN 1 ELSE 0 END) / COUNT(*), 1) AS rate_pct
FROM cases
GROUP BY AnaesthesiaType;

--Q6 Specialties with more than 40 cases
SELECT Specialty FROM cases 
group by Specialty
HAVING COUNT(*) > 40;

--Q7 Five longest cases
SELECT Specialty, DurationMin FROM cases
ORDER BY DurationMin DESC
LIMIT 5;

--Q8 Average duration by urgency
SELECT Urgency, ROUND(AVG(DurationMin),1)
FROM cases
GROUP BY Urgency;

SELECT AnaesthesiaType,
       Complication,
       CASE WHEN Complication <> 'None' THEN 1 ELSE 0 END AS had_complication
FROM cases
LIMIT 10;

SELECT Specialty, 
	COUNT(Specialty) AS cases,
	SUM(case when Urgency = 'Emergency' THEN 1 ELSE 0 END) AS emergency,
	ROUND(100.0 * sum(case when Urgency = 'Emergency' THEN 1 ELSE 0 END)/COUNT(*), 1) AS em_share
FROM cases
GROUP BY Specialty
ORDER BY em_share desc;


SELECT Urgency, 
	COUNT(Outcome),
	SUM(CASE WHEN Outcome = 'ICU' THEN 1 ELSE 0 END) AS ICU,
	ROUND(100.0 * SUM(CASE WHEN Outcome='ICU' THEN 1 ELSE 0 END)/COUNT(*), 1) as icu_pct
FROM cases
GROUP BY Urgency;
