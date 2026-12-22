-- RESQGRID Helper Queries (Dashboard KPIs, GIS Map & AI Analysis)

-- 1. Dashboard Top KPI Summary Cards
SELECT
    COUNT(*) AS total_incidents,
    COUNT(*) FILTER (WHERE status = 'reported') AS awaiting_verification,
    COUNT(*) FILTER (WHERE status IN ('assigned', 'in_progress')) AS active_responses,
    COUNT(*) FILTER (WHERE status = 'resolved' AND updated_at::date = CURRENT_DATE) AS resolved_today
FROM incidents;

-- 2. Live Map & Incident Feed (Joins latest AI analysis)
SELECT
    i.id,
    i.title,
    i.type,
    i.priority,
    i.status,
    i.latitude,
    i.longitude,
    i.verification_notes,
    i.duplicate_of_incident_id,
    i.created_at,
    a.summary AS ai_summary,
    a.suggested_priority AS ai_suggested_priority,
    a.confidence_score AS ai_confidence,
    a.recommended_action AS ai_recommendation
FROM incidents i
LEFT JOIN incident_ai_analyses a ON a.incident_id = i.id
ORDER BY
    CASE i.priority
        WHEN 'P1' THEN 1
        WHEN 'P2' THEN 2
        WHEN 'P3' THEN 3
        WHEN 'P4' THEN 4
    END,
    i.created_at DESC;

-- 3. Active Responder Assignments
SELECT
    ia.id AS assignment_id,
    i.title AS incident_title,
    i.priority,
    r.unit_name,
    ia.assignment_status,
    ia.progress_notes,
    ia.updated_at
FROM incident_assignments ia
JOIN incidents i ON i.id = ia.incident_id
JOIN responders r ON r.id = ia.responder_id
WHERE ia.assignment_status NOT IN ('completed', 'cancelled')
ORDER BY ia.updated_at DESC;

-- 4. Possible Duplicate Incidents View
SELECT
    d.id AS duplicate_id,
    d.title AS duplicate_title,
    d.duplicate_of_incident_id AS original_incident_id,
    o.title AS original_title,
    d.status
FROM incidents d
JOIN incidents o ON o.id = d.duplicate_of_incident_id;