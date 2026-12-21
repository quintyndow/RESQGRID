
-- RESQGRID PostgreSQL Database Schema

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    role VARCHAR(30) NOT NULL
        CHECK (role IN ('citizen', 'responder', 'admin')),
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE incidents (
    incident_id VARCHAR(20) PRIMARY KEY,
    description VARCHAR(2000) NOT NULL,
    latitude DOUBLE PRECISION NOT NULL
        CHECK (latitude BETWEEN -90 AND 90),
    longitude DOUBLE PRECISION NOT NULL
        CHECK (longitude BETWEEN -180 AND 180),
    incident_type VARCHAR(50),
    priority VARCHAR(2)
        CHECK (priority IN ('P1', 'P2', 'P3', 'P4')),
    status VARCHAR(30) NOT NULL DEFAULT 'reported'
        CHECK (status IN (
            'reported', 'verified', 'assigned',
            'in_progress', 'resolved', 'rejected', 'cancelled'
        )),
    reporter_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
    duplicate_of_incident_id VARCHAR(20)
        REFERENCES incidents(incident_id) ON DELETE SET NULL,
    verification_notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE responders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL
        REFERENCES users(id) ON DELETE CASCADE,
    unit_name VARCHAR(100),
    availability_status VARCHAR(30) NOT NULL DEFAULT 'available'
        CHECK (availability_status IN ('available', 'busy', 'offline')),
    current_latitude DOUBLE PRECISION
        CHECK (current_latitude BETWEEN -90 AND 90),
    current_longitude DOUBLE PRECISION
        CHECK (current_longitude BETWEEN -180 AND 180),
    updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE incident_assignments (
    id SERIAL PRIMARY KEY,
    incident_id VARCHAR(20) NOT NULL
        REFERENCES incidents(incident_id) ON DELETE RESTRICT,
    responder_id INTEGER NOT NULL
        REFERENCES responders(id) ON DELETE RESTRICT,
    assignment_status VARCHAR(30) NOT NULL DEFAULT 'assigned'
        CHECK (assignment_status IN (
            'assigned', 'en_route', 'on_scene', 'completed', 'cancelled'
        )),
    progress_notes TEXT,
    assigned_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE incident_ai_analyses (
    id SERIAL PRIMARY KEY,
    incident_id VARCHAR(20) NOT NULL
        REFERENCES incidents(incident_id) ON DELETE CASCADE,
    summary TEXT,
    recommended_action TEXT,
    suggested_category VARCHAR(50),
    suggested_priority VARCHAR(2)
        CHECK (suggested_priority IN ('P1', 'P2', 'P3', 'P4')),
    confidence_score NUMERIC(4,3)
        CHECK (confidence_score BETWEEN 0 AND 1),
    duplicate_candidate BOOLEAN NOT NULL DEFAULT FALSE,
    analysis_status VARCHAR(30) NOT NULL DEFAULT 'pending'
        CHECK (analysis_status IN ('pending', 'completed', 'failed')),
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_incidents_status ON incidents(status);
CREATE INDEX idx_incidents_created_at ON incidents(created_at DESC);
CREATE INDEX idx_assignments_incident ON incident_assignments(incident_id);
CREATE INDEX idx_ai_analyses_incident ON incident_ai_analyses(incident_id);
