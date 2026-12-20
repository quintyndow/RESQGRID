-- RESQGRID PostgreSQL Schema (Revised per API Spec)

-- 1. USERS TABLE
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    role VARCHAR(30) NOT NULL CHECK (role IN ('citizen', 'responder', 'admin')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. INCIDENTS TABLE
CREATE TABLE incidents (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    type VARCHAR(50) NOT NULL,
    -- Change 1: Priority aligned with P1, P2, P3, P4
    priority VARCHAR(10) NOT NULL CHECK (priority IN ('P1', 'P2', 'P3', 'P4')),
    -- Change 2: Added 'rejected' and 'cancelled' to status
    status VARCHAR(30) NOT NULL DEFAULT 'reported'
        CHECK (status IN ('reported', 'verified', 'assigned', 'in_progress', 'resolved', 'rejected', 'cancelled')),
    -- Change 8: Coordinate validation
    latitude DOUBLE PRECISION NOT NULL CHECK (latitude BETWEEN -90 AND 90),
    longitude DOUBLE PRECISION NOT NULL CHECK (longitude BETWEEN -180 AND 180),
    -- Change 3: Nullable reporter_id for anonymous reporting
    reporter_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
    -- Change 5: Self-referencing column for possible duplicates
    duplicate_of_incident_id INTEGER REFERENCES incidents(id) ON DELETE SET NULL,
    -- Change 7: Admin verification notes
    verification_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. RESPONDERS TABLE (Optional extra details for responders)
CREATE TABLE responders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    unit_name VARCHAR(100),
    availability_status VARCHAR(30) NOT NULL DEFAULT 'available'
        CHECK (availability_status IN ('available', 'busy', 'offline')),
    current_latitude DOUBLE PRECISION CHECK (current_latitude BETWEEN -90 AND 90),
    current_longitude DOUBLE PRECISION CHECK (current_longitude BETWEEN -180 AND 180),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4. INCIDENT ASSIGNMENTS TABLE
CREATE TABLE incident_assignments (
    id SERIAL PRIMARY KEY,
    incident_id INTEGER NOT NULL REFERENCES incidents(id) ON DELETE RESTRICT,
    responder_id INTEGER NOT NULL REFERENCES responders(id) ON DELETE RESTRICT,
    -- Change 6: Assignment progress/status for responder updates
    assignment_status VARCHAR(30) NOT NULL DEFAULT 'assigned'
        CHECK (assignment_status IN ('assigned', 'en_route', 'on_scene', 'completed', 'cancelled')),
    progress_notes TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. INCIDENT AI ANALYSES TABLE (Change 4)
CREATE TABLE incident_ai_analyses (
    id SERIAL PRIMARY KEY,
    incident_id INTEGER NOT NULL REFERENCES incidents(id) ON DELETE CASCADE,
    summary TEXT,
    recommended_action TEXT,
    suggested_priority VARCHAR(10) CHECK (suggested_priority IN ('P1', 'P2', 'P3', 'P4')),
    confidence_score NUMERIC(4,3) CHECK (confidence_score BETWEEN 0 AND 1),
    analysis_status VARCHAR(30) NOT NULL DEFAULT 'pending'
        CHECK (analysis_status IN ('pending', 'completed', 'failed')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
