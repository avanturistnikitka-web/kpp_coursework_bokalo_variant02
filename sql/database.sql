DROP DATABASE IF EXISTS eco_incidents;
CREATE DATABASE IF NOT EXISTS eco_incidents
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE eco_incidents;

CREATE TABLE IF NOT EXISTS locations (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(32) NOT NULL UNIQUE,
    name VARCHAR(120) NOT NULL,
    region VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS incidents (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    location_id BIGINT NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    state VARCHAR(20) NOT NULL DEFAULT 'REGISTERED',
    f1 DOUBLE NOT NULL DEFAULT 0.0,
    f2 DOUBLE NOT NULL DEFAULT 0.0,
    f3 DOUBLE NOT NULL DEFAULT 0.0,
    risk_index DOUBLE NOT NULL DEFAULT 0.0,
    CONSTRAINT fk_incidents_location
        FOREIGN KEY (location_id) REFERENCES locations(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_incidents_state
        CHECK (state IN ('REGISTERED', 'VERIFIED', 'RESPONSE', 'CLOSED'))
);

CREATE TABLE IF NOT EXISTS observations (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    incident_id BIGINT NOT NULL,
    metric_name VARCHAR(80) NOT NULL,
    value DOUBLE NOT NULL,
    threshold DOUBLE NOT NULL,
    duration_score DOUBLE NOT NULL,
    scale_score DOUBLE NOT NULL,
    CONSTRAINT fk_observations_incident
        FOREIGN KEY (incident_id) REFERENCES incidents(id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS response_actions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    incident_id BIGINT NOT NULL,
    action_type VARCHAR(100) NOT NULL,
    executor VARCHAR(100) NOT NULL,
    planned_date DATE NOT NULL,
    CONSTRAINT fk_actions_incident
        FOREIGN KEY (incident_id) REFERENCES incidents(id)
        ON DELETE CASCADE ON UPDATE CASCADE
);
INSERT IGNORE INTO locations (code, name, region) VALUES
('LOC-01', 'Річка Ворскла (ділянка 1)', 'Полтавська область'),
('LOC-02', 'Промзона №2', 'Полтавська область');

INSERT INTO incidents (location_id, title, description, state, f1, f2, f3, risk_index) VALUES
    (1, 'Перевищення показників забруднення води', 'Зафіксовано відхилення норми під час планового обстеження', 'REGISTERED', 75.0, 60.0, 50.0, 63.5);

INSERT INTO observations (incident_id, metric_name, value, threshold, duration_score, scale_score) VALUES
    (1, 'Turbidity', 18.5, 10.0, 60.0, 50.0);

INSERT INTO response_actions (incident_id, action_type, executor, planned_date) VALUES
    (1, 'Відбір проб та локалізація джерела', 'Інспекція з охорони довкілля', '2026-12-05');