-- В задании 3 (archived, area_id) сначала отсекаем архивные, затем группируем по региону
CREATE INDEX idx_vacancies_archived_area
    ON vacancies (archived, area_id);

-- в задании 4 ускоряем GROUP BY по месяцу публикации вакансий
CREATE INDEX idx_vacancies_published_month
    ON vacancies (DATE_TRUNC('month', published_at));

-- то же, только для резюме
CREATE INDEX idx_resumes_published_month
    ON resumes (DATE_TRUNC('month', published_at));

-- в задании 5 составной (vacancy_id, applied_at) покрывает JOIN и фильтр BETWEEN за один проход
CREATE INDEX idx_applications_vacancy_applied
    ON applications (vacancy_id, applied_at);