EXPLAIN ANALYSE WITH top_vacancy_month AS (
    SELECT TO_CHAR(published_at, 'YYYY-MM') AS month, COUNT (*) AS cnt, 'vacancies' AS source
    FROM vacancies
    GROUP BY month
    ORDER BY cnt
    DESC LIMIT 1),

top_resume_month AS (
    SELECT TO_CHAR(published_at, 'YYYY-MM') AS month, COUNT (*) AS cnt, 'resumes' AS source
    FROM resumes
    GROUP BY month
    ORDER BY cnt
    DESC LIMIT 1)

SELECT *
FROM top_vacancy_month
UNION ALL
SELECT *
FROM top_resume_month;