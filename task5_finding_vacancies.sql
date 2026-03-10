EXPLAIN ANALYSE SELECT v.id, v.title, COUNT(a.id) AS applications_first_week
FROM vacancies v
    JOIN applications a ON a.vacancy_id = v.id
WHERE a.applied_at BETWEEN v.published_at
    AND v.published_at + INTERVAL '7 days'
GROUP BY v.id, v.title
HAVING COUNT(a.id) > 5
ORDER BY applications_first_week DESC;