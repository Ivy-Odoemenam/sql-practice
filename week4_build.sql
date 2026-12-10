SELECT COUNT(*) AS total_cases, 
	ROUND(100.0 * SUM(CASE WHEN Complication <> 'None' THEN 1 ELSE 0 END)/COUNT(*), 1) AS complication_rate,
	ROUND(100.0 * SUM(CASE WHEN Urgency = 'Emergency' THEN 1 ELSE 0 END)/COUNT(*), 1) AS emergency_share,
	ROUND(AVG(DurationMin), 1) AS Avg_duration
FROM cases;


SELECT Outcome, COUNT(*) as Cases, 
	ROUND(100.0 * COUNT(*)/(SELECT COUNT(*) from cases), 1) AS PCT
FROM cases
GROUP BY Outcome
ORDER BY cases DESC;


SELECT Specialty, Urgency, count(*), ROUND(AVG(DurationMin),1),
ROUND(AVG(CASE WHEN Urgency = 'Elective' THEN DurationMin END), 1) AS elective_avg
FROM cases
GROUP BY Specialty, Urgency;

SELECT CaseID, COUNT(*) AS times
FROM cases
GROUP BY CaseID
ORDER BY times DESC
LIMIT 5;

-- Check 1: duplicate case IDs (expected: 0 rows)
SELECT CaseID, COUNT(*) AS times
FROM cases
GROUP BY CaseID
HAVING COUNT(*) > 1;

-- Check 2: missing specialty (expected: 0 rows)
SELECT *
FROM cases
WHERE Specialty IS NULL OR Specialty = '';

SELECT Specialty, COUNT(*) AS times
FROM cases
GROUP BY Specialty
HAVING COUNT(*) > 1;