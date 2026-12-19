-- Healthcare SQL Analysis: KPI queries (portfolio/practice project)
-- Sample schema only. Use synthetic data; never real patient data.
-- Dialect notes: DATE_TRUNC is PostgreSQL. For MySQL use DATE_FORMAT(date, '%Y-%m-01');
-- for SQLite use strftime('%Y-%m-01', date).

-- 1) Monthly patient volume: completed encounters by month and department
SELECT
    DATE_TRUNC('month', e.encounter_date) AS encounter_month,
    d.department_name,
    COUNT(*) AS completed_encounters,
    COUNT(DISTINCT e.patient_id) AS distinct_patients
FROM encounters e
JOIN departments d ON d.department_id = e.department_id
GROUP BY DATE_TRUNC('month', e.encounter_date), d.department_name
ORDER BY encounter_month, d.department_name;

-- 2) Appointment no-show rate by department
-- Denominator: appointments that were not cancelled (Completed + No-Show).
SELECT
    d.department_name,
    COUNT(*) AS scheduled_appointments,
    SUM(CASE WHEN a.status = 'No-Show' THEN 1 ELSE 0 END) AS no_shows,
    ROUND(
        100.0 * SUM(CASE WHEN a.status = 'No-Show' THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN a.status IN ('Completed', 'No-Show') THEN 1 ELSE 0 END), 0),
        2
    ) AS no_show_rate_pct
FROM appointments a
JOIN departments d ON d.department_id = a.department_id
GROUP BY d.department_name
ORDER BY no_show_rate_pct DESC;

-- 3) Department performance summary
SELECT
    d.department_name,
    COUNT(*) AS total_appointments,
    SUM(CASE WHEN a.status = 'Completed' THEN 1 ELSE 0 END) AS completed_visits,
    SUM(CASE WHEN a.status = 'No-Show' THEN 1 ELSE 0 END) AS no_shows,
    SUM(CASE WHEN a.status = 'Cancelled' THEN 1 ELSE 0 END) AS cancellations,
    ROUND(
        100.0 * SUM(CASE WHEN a.status = 'Completed' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS completion_rate_pct
FROM appointments a
JOIN departments d ON d.department_id = a.department_id
GROUP BY d.department_name
ORDER BY completion_rate_pct DESC;

-- 4) Top providers by completed visits
SELECT
    p.provider_name,
    d.department_name,
    COUNT(*) AS completed_visits
FROM appointments a
JOIN providers p ON p.provider_id = a.provider_id
JOIN departments d ON d.department_id = a.department_id
WHERE a.status = 'Completed'
GROUP BY p.provider_name, d.department_name
ORDER BY completed_visits DESC
LIMIT 10;

-- 5) Repeat-visit patients (more than one completed encounter)
SELECT
    patient_id,
    COUNT(*) AS encounter_count,
    MIN(encounter_date) AS first_encounter,
    MAX(encounter_date) AS last_encounter
FROM encounters
GROUP BY patient_id
HAVING COUNT(*) > 1
ORDER BY encounter_count DESC;
