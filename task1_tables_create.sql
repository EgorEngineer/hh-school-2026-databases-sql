CREATE TABLE areas
(
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE specializations
(
    id   SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL
);

CREATE TABLE employers
(
    id         SERIAL PRIMARY KEY,
    name       VARCHAR(200) NOT NULL,
    area_id    INTEGER REFERENCES areas (id),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE applicants
(
    id         SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(150) UNIQUE NOT NULL,
    phone      VARCHAR(20),
    birth_date DATE,
    area_id    INTEGER REFERENCES areas (id),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE vacancies
(
    id                SERIAL PRIMARY KEY,
    title             VARCHAR(255) NOT NULL,
    employer_id       INTEGER REFERENCES employers (id),
    area_id           INTEGER REFERENCES areas (id),
    specialization_id INTEGER REFERENCES specializations (id),
    experience        VARCHAR(50), 
    employment        VARCHAR(50), 
    schedule          VARCHAR(50), 
    compensation_from INTEGER,
    compensation_to   INTEGER,
    currency          VARCHAR(10) DEFAULT 'RUB',
    description       TEXT,
    published_at      TIMESTAMP NOT NULL,
    archived          BOOLEAN DEFAULT FALSE
);

CREATE TABLE resumes
(
    id                SERIAL PRIMARY KEY,
    applicant_id      INTEGER REFERENCES applicants (id),
    title             VARCHAR(255) NOT NULL,        
    area_id           INTEGER REFERENCES areas (id),
    specialization_id INTEGER REFERENCES specializations (id),
    experience        VARCHAR(50),
    employment        VARCHAR(50),
    schedule          VARCHAR(50),
    compensation      INTEGER,
    currency          VARCHAR(10) DEFAULT 'RUB',
    total_experience  INTEGER,                          
    status            VARCHAR(50) DEFAULT 'active', 
    published_at      TIMESTAMP NOT NULL
);

CREATE TABLE applications
(
    id           SERIAL PRIMARY KEY,
    vacancy_id   INTEGER REFERENCES vacancies (id),
    resume_id    INTEGER REFERENCES resumes (id),
    status       VARCHAR(50) DEFAULT 'pending',
    cover_letter TEXT,
    applied_at   TIMESTAMP NOT NULL,
    UNIQUE (vacancy_id, resume_id)
);
