-- RESQGRID Simulated Seed Data (aligned with revised schema.sql)

-- 1. USERS (citizens, responders, admin)
INSERT INTO users (name, email, password_hash, role) VALUES
    ('Admin Control', 'admin@resqgrid.local', 'hashed_pw_admin_01', 'admin'),
    ('Aarav Sharma', 'aarav.citizen@resqgrid.local', 'hashed_pw_cit_01', 'citizen'),
    ('Vikram Thakur', 'vikram.resp@resqgrid.local', 'hashed_pw_resp_01', 'responder'),
    ('Neha Verma', 'neha.resp@resqgrid.local', 'hashed_pw_resp_02', 'responder');

-- 2. RESPONDERS
INSERT INTO responders (user_id, unit_name, availability_status, current_latitude, current_longitude) VALUES
    (3, 'Shimla Rapid Response Unit 1', 'busy', 31.1040, 77.1710),
    (4, 'Solan Rescue Squad 2', 'available', 30.9045, 77.0967);

-- 3. INCIDENTS (includes P1-P4 priorities, anonymous reporting, and a duplicate reference)
INSERT INTO incidents (
    title, description, type, priority, status,
    latitude, longitude, reporter_id, duplicate_of_incident_id, verification_notes
) VALUES
    (
        'Flooding reported near residential area',
        'Heavy waterlogging blocking main street access near Lower Bazar.',
        'Natural Disaster', 'P1', 'reported',
        31.1048, 77.1734, 2, NULL,
        NULL
    ),
    (
        'Vehicle collision on main road',
        'Two-car collision causing traffic congestion near Solan Bypass.',
        'Road Accident', 'P2', 'verified',
        30.9084, 77.0999, 2, NULL,
        'Verified by traffic police control room.'
    ),
    (
        'Fire reported in commercial building',
        'Short circuit spark in ground-floor electrical room.',
        'Fire Emergency', 'P1', 'in_progress',
        30.7333, 76.7794, NULL, NULL,
        'Anonymous report confirmed by fire station dispatch.'
    ),
    (
        'Duplicate: Flooding near Lower Bazar',
        'Another citizen report of the same waterlogging incident.',
        'Natural Disaster', 'P1', 'rejected',
        31.1050, 77.1736, NULL, 1,
        'Marked as duplicate of Incident #1.'
    ),
    (
        'Fallen tree branch on pedestrian lane',
        'Minor obstruction on local walkway, no injuries reported.',
        'Obstruction', 'P4', 'resolved',
        31.0978, 77.1765, 2, NULL,
        'Cleared by municipal team.'
    );

-- 4. INCIDENT ASSIGNMENTS
INSERT INTO incident_assignments (incident_id, responder_id, assignment_status, progress_notes) VALUES
    (2, 2, 'assigned', 'Solan Rescue Squad 2 notified and preparing to depart.'),
    (3, 1, 'on_scene', 'Fire unit on site; power isolated and situation contained.');

-- 5. INCIDENT AI ANALYSES
INSERT INTO incident_ai_analyses (
    incident_id, summary, recommended_action, suggested_priority, confidence_score, analysis_status
) VALUES
    (1, 'Severe urban flooding reported in residential zone.', 'Dispatch drainage & rescue team immediately.', 'P1', 0.940, 'completed'),
    (2, 'Moderate road collision blocking one lane.', 'Send traffic police and medical standby.', 'P2', 0.890, 'completed'),
    (3, 'Active electrical fire in commercial premises.', 'Cut local power supply and deploy fire engine.', 'P1', 0.960, 'completed'),
    (4, 'Likely duplicate of existing flooding incident #1.', 'Link to Incident #1 and close duplicate.', 'P1', 0.910, 'completed'),
    (5, 'Low-risk walkway obstruction.', 'Assign municipal cleanup crew.', 'P4', 0.820, 'completed');