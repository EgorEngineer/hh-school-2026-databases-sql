EXPLAIN ANALYSE SELECT a.id AS area_id,
       a.name AS area_name,
       COUNT(v.id) AS vacancy_count,
       ROUND(AVG(v.compensation_from), 2) AS avg_from,
       ROUND(AVG(v.compensation_to), 2) AS avg_to,
       ROUND(AVG((v.compensation_from + v.compensation_to) / 2.0), 2) AS avg_mid
FROM vacancies v
    JOIN areas a ON a.id = v.area_id
WHERE v.archived = FALSE
  AND (v.compensation_from IS NOT NULL OR v.compensation_to IS NOT NULL)
GROUP BY a.id, a.name
ORDER BY avg_mid DESC NULLS LAST;