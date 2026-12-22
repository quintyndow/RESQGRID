-- RESQGRID Database Validation Tests
-- Run in PostgreSQL / pgAdmin 4 after schema.sql and seed.sql

-- TEST 1: Valid incident insertion
DO $$
DECLARE
    new_id INT;
BEGIN
    INSERT INTO incidents (title, description, type, priority, status, latitude, longitude, reporter_id)
    VALUES ('Test Landslide', 'Validation test entry', 'Landslide', 'P2', 'reported', 31.1055, 77.1720, 2)
    RETURNING id INTO new_id;

    DELETE FROM incidents WHERE id = new_id;
    RAISE NOTICE 'TEST 1 PASS: Valid incident inserted and cleaned up (id=%)', new_id;
END $$;

-- TEST 2a: Invalid latitude (> 90) must be rejected
DO $$
BEGIN
    INSERT INTO incidents (title, type, priority, status, latitude, longitude)
    VALUES ('Bad Lat Test', 'Other', 'P3', 'reported', 120.5, 77.17);
    RAISE EXCEPTION 'TEST 2a FAIL: Invalid latitude (> 90) was wrongly accepted!';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'TEST 2a PASS: Invalid latitude (> 90) properly rejected by CHECK constraint.';
END $$;

-- TEST 2b: Invalid longitude (< -180) must be rejected
DO $$
BEGIN
    INSERT INTO incidents (title, type, priority, status, latitude, longitude)
    VALUES ('Bad Lon Test', 'Other', 'P3', 'reported', 31.10, -200.0);
    RAISE EXCEPTION 'TEST 2b FAIL: Invalid longitude (< -180) was wrongly accepted!';
EXCEPTION
    WHEN check_violation THEN
        RAISE NOTICE 'TEST 2b PASS: Invalid longitude (< -180) properly rejected by CHECK constraint.';
END $$;

-- TEST 3: Anonymous reporting (reporter_id = NULL) must be allowed
DO $$
DECLARE
    anon_id INT;
BEGIN
    INSERT INTO incidents (title, description, type, priority, status, latitude, longitude, reporter_id)
    VALUES ('Anonymous Fire Report', 'Reported without user login', 'Fire Emergency', 'P1', 'reported', 31.1020, 77.1750, NULL)
    RETURNING id INTO anon_id;

    DELETE FROM incidents WHERE id = anon_id;
    RAISE NOTICE 'TEST 3 PASS: Anonymous incident (reporter_id IS NULL) accepted cleanly (id=%)', anon_id;
END $$;

-- TEST 4: Duplicate relationship (self-referencing FK) must link to an existing incident
DO $$
DECLARE
    dup_id INT;
BEGIN
    -- Valid duplicate reference to incident id = 1
    INSERT INTO incidents (title, type, priority, status, latitude, longitude, duplicate_of_incident_id)
    VALUES ('Valid Duplicate Test', 'Natural Disaster', 'P1', 'rejected', 31.1049, 77.1735, 1)
    RETURNING id INTO dup_id;
    DELETE FROM incidents WHERE id = dup_id;

    -- Invalid duplicate reference to non-existent incident id = 99999
    BEGIN
        INSERT INTO incidents (title, type, priority, status, latitude, longitude, duplicate_of_incident_id)
        VALUES ('Invalid Duplicate Test', 'Natural Disaster', 'P1', 'rejected', 31.1049, 77.1735, 99999);
        RAISE EXCEPTION 'TEST 4 FAIL: Non-existent duplicate_of_incident_id was wrongly accepted!';
    EXCEPTION
        WHEN foreign_key_violation THEN
            RAISE NOTICE 'TEST 4 PASS: Valid duplicate linked to #1, and invalid duplicate FK properly rejected.';
    END;
END $$;