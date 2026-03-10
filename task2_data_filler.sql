INSERT INTO areas (id, name)
VALUES (1, 'Москва'),
       (2, 'Санкт-Петербург'),
       (3, 'Новосибирск'),
       (4, 'Екатеринбург'),
       (5, 'Казань'),
       (6, 'Нижний Новгород'),
       (7, 'Самара'),
       (8, 'Омск'),
       (9, 'Ростов-на-Дону'),
       (10, 'Уфа'),
       (11, 'Красноярск'),
       (12, 'Воронеж'),
       (13, 'Пермь'),
       (14, 'Волгоград'),
       (15, 'Краснодар'),
       (16, 'Саратов'),
       (17, 'Тюмень'),
       (18, 'Тольятти'),
       (19, 'Ижевск'),
       (20, 'Барнаул'),
       (21, 'Ульяновск'),
       (22, 'Иркутск'),
       (23, 'Хабаровск'),
       (24, 'Ярославль'),
       (25, 'Владивосток'),
       (26, 'Махачкала'),
       (27, 'Томск'),
       (28, 'Оренбург'),
       (29, 'Кемерово'),
       (30, 'Рязань');

INSERT INTO specializations (id, name)
VALUES (1, 'Разработка'),
       (2, 'Тестирование'),
       (3, 'Администрирование'),
       (4, 'Digital-маркетинг'),
       (5, 'SEO'),
       (6, 'Бухгалтерия'),
       (7, 'Финансовая аналитика'),
       (8, 'Менеджер по продажам'),
       (9, 'Рекрутмент'),
       (10, 'UI/UX дизайн'),
       (11, 'Графический дизайн'),
       (12, 'Data Science'),
       (13, 'DevOps'),
       (14, 'Product Management'),
       (15, 'Системное администрирование');

INSERT INTO employers (id, name, area_id)
VALUES (1, 'Яндекс', 1),
       (2, 'Сбербанк', 1),
       (3, 'Тинькофф', 1),
       (4, 'Avito', 1),
       (5, 'Ozon', 1),
       (6, 'Wildberries', 2),
       (7, 'ВКонтакте', 2),
       (8, 'Mail.ru Group', 1),
       (9, 'Kaspersky', 1),
       (10, 'HeadHunter', 1),
       (11, 'МТС', 1),
       (12, 'Мегафон', 1),
       (13, 'Ростелеком', 1),
       (14, 'Lamoda', 1),
       (15, '2ГИС', 3),
       (16, 'Selectel', 2),
       (17, 'JetBrains', 2),
       (18, 'Delivery Club', 1),
       (19, 'Газпром', 1),
       (20, 'Роснефть', 1);

INSERT INTO applicants (id, first_name, last_name, email, phone, birth_date, area_id)
SELECT i,
       (ARRAY [
           'Александр','Дмитрий','Максим','Сергей','Андрей',
           'Алексей','Артём','Илья','Кирилл','Михаил',
           'Анна','Мария','Елена','Ольга','Наталья',
           'Екатерина','Татьяна','Юлия','Ирина','Светлана'
           ])[1 + (i % 20)],
       (ARRAY [
           'Иванов','Смирнов','Кузнецов','Попов','Васильев',
           'Петров','Соколов','Михайлов','Новиков','Фёдоров',
           'Морозов','Волков','Алексеев','Лебедев','Семёнов',
           'Егоров','Павлов','Козлов','Степанов','Николаев'
           ])[1 + (i % 20)],
       'user' || i || '@example.com',
       '+7900' || LPAD((i % 10000000)::TEXT, 7, '0'),
       ('1975-01-01'::DATE + ((i % 18250) || ' days')::INTERVAL)::DATE,
       (1 + (i % 30))
FROM generate_series(1, 100000) AS i;

INSERT INTO vacancies (title, employer_id, area_id, specialization_id,
                       experience, employment, schedule,
                       compensation_from, compensation_to, currency,
                       description, published_at, archived)
SELECT (ARRAY [
    'Junior разработчик','Middle разработчик','Senior разработчик',
    'Python разработчик','Java разработчик','Frontend разработчик',
    'Backend разработчик','DevOps инженер','QA инженер',
    'Тестировщик','Менеджер по продажам','Маркетолог',
    'SEO специалист','UI/UX дизайнер','Аналитик данных',
    'Бухгалтер','Рекрутер','HR менеджер',
    'Data Scientist','Product Manager','ML инженер',
    'Системный администратор','Финансовый аналитик','Графический дизайнер',
    'Fullstack разработчик'
    ])[1 + (i % 25)],
       (1 + (i % 20)),
       (1 + (i % 30)),
       (1 + (i % 15)),
       (ARRAY ['noExperience','between1And3','between3And6','moreThan6'])[1 + (i % 4)],
       (ARRAY ['full','part','project','volunteer'])[1 + (i % 4)],
       (ARRAY ['fullDay','flexible','remote','shift'])[1 + (i % 4)],
       40000 + (i % 29) * 5000,
       40000 + (i % 29) * 5000 + 10000 + (i % 15) * 5000,
       'RUR',
       'Описание вакансии #' || i,
       '2020-01-01'::TIMESTAMP + ((i % 2192) || ' days')::INTERVAL,
       (i % 10 = 0)
FROM generate_series(1, 10000) AS i;

INSERT INTO resumes (applicant_id, title, area_id, specialization_id,
                     experience, employment, schedule,
                     compensation, currency, total_experience,
                     status, published_at)
SELECT i,
       (ARRAY [
           'Junior разработчик','Middle разработчик','Senior разработчик',
           'Python разработчик','Java разработчик','Frontend разработчик',
           'Backend разработчик','DevOps инженер','QA инженер',
           'Менеджер по продажам','Маркетолог','SEO специалист',
           'UI/UX дизайнер','Аналитик данных','Бухгалтер',
           'Рекрутер','HR менеджер','Data Scientist',
           'Product Manager','Системный администратор'
           ])[1 + (i % 20)],
       (1 + (i % 30)),
       (1 + (i % 15)),
       (ARRAY ['noExperience','between1And3','between3And6','moreThan6'])[1 + (i % 4)],
       (ARRAY ['full','part','project','volunteer'])[1 + (i % 4)],
       (ARRAY ['fullDay','flexible','remote','shift'])[1 + (i % 4)],
       35000 + (i % 30) * 5000,
       'RUR',
       (i % 200),
       (ARRAY ['active','active','active','blocked','deleted'])[1 + (i % 5)],
       '2020-01-01'::TIMESTAMP + ((i % 2192) || ' days')::INTERVAL
FROM generate_series(1, 100000) AS i;

INSERT INTO applications (vacancy_id, resume_id, status, cover_letter, applied_at)
SELECT DISTINCT v.id                                                                AS vacancy_id,
                r.id                                                                AS resume_id,
                (ARRAY ['pending','viewed','invited','rejected'])[1 + (r.id % 4)]   AS status,
                CASE WHEN r.id % 3 = 0 THEN 'Сопроводительное письмо #' || r.id ELSE NULL END,
                v.published_at + (((r.id * 3 + gs * 11) % 45) || ' days')::INTERVAL AS applied_at
FROM resumes r
         CROSS JOIN generate_series(1, 5) AS gs
         JOIN vacancies v ON v.id = 1 + ((r.id * 7 + gs) % 10000)
ON CONFLICT (vacancy_id, resume_id) DO NOTHING;