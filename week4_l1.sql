-- Q1: total cases (expected 420)
SELECT COUNT(*) FROM cases;

-- Q2: total emergency cases (expected 75)
SELECT COUNT(*) FROM cases WHERE Urgency = 'Emergency';

-- Q3: total cases with ASA grade 4 or 5 (expected 47)
SELECT COUNT(*) FROM cases WHERE ASA >= 4;

-- Q4: total orthopaedics emergency cases (expected 11)
SELECT COUNT(*) FROM cases WHERE Specialty = 'Orthopaedics' AND Urgency = 'Emergency';

-- Q5: total cases  lasting over 150 mins (expected 24)
SELECT COUNT(*) FROM cases WHERE DurationMin > 150;

-- Q6: total cases in September 2026 (expected 73)
SELECT COUNT(*) FROM cases WHERE Date BETWEEN '2026-09-01' AND '2026-09-30';

-- Q7: total cases with complications (expected 42)
SELECT COUNT(*) FROM cases WHERE Complication <> 'None';

-- Q8: total cases using general or spinal anaesthesia (expected 320)
SELECT COUNT(*) FROM cases WHERE AnaesthesiaType IN ('General', 'Spinal');
