# RESQGRID – User Workflow

## 1. Introduction

RESQGRID is an emergency response coordination platform designed to help citizens report emergencies and support administrators and response teams in managing incidents efficiently.

This document explains the complete workflow from incident reporting to incident resolution.

## 2. Citizen Reporting Workflow

1. The citizen opens the RESQGRID platform.
2. The citizen accesses the incident reporting section.
3. The citizen enters the required information:
   - Incident title
   - Incident description
   - Emergency category
   - Incident location
   - Image or other supporting information, if available
4. The citizen submits the report.
5. The system receives the incident report and stores the submitted information.
6. The incident receives the initial status `reported`.
7. The citizen can view the incident status when available.

## 3. AI-Based Incident Classification

1. After receiving a report, the system sends the available incident information for AI-assisted analysis.
2. The AI analyses the description and available details.
3. The AI suggests an appropriate emergency category and priority level.
4. The system makes the AI-generated suggestions available for administrative review.
5. AI suggestions are not treated as final verification or authorization for dispatch.
6. The standardized incident categories are:

   - `medical_emergency`
   - `fire_emergency`
   - `road_accident`
   - `crime_security`
   - `natural_disaster`
   - `rescue_emergency`
   - `infrastructure_emergency`
   - `other_unknown`

## 4. Admin Verification Workflow

1. The administrator opens the admin dashboard.
2. The administrator views submitted incident reports.
3. The administrator checks the incident description, category, location and AI suggestions.
4. The administrator identifies incomplete, suspicious or duplicate reports.
5. The administrator verifies the available information.
6. The administrator can correct the category or priority when necessary.
7. After successful verification, the incident status can be updated to `verified`.
8. Verified incidents can proceed to response-team assignment.

## 5. Response-Team Assignment Workflow

1. The administrator views verified incidents requiring assistance.
2. The administrator selects an appropriate response team based on the emergency type and available resources.
3. The incident details and location are shared with the assigned team.
4. The response team receives the assignment.
5. The incident status is updated to `assigned`.
6. The team proceeds according to the incident information.
7. When response activities begin, the incident status can be updated to `in_progress`.

## 6. Incident Progress and Resolution

1. The assigned response team reviews the incident details.
2. The team updates its progress through the available platform functionality.
3. The administrator monitors progress through the dashboard.
4. Once the emergency response is completed, an authorized user marks the incident as resolved.
5. The incident status is updated to `resolved`.
6. The final incident information and updates remain available for record-keeping.

## 7. AI Classification Failure – Manual Fallback

If the AI system cannot classify an incident reliably:

1. The incident report is still preserved.
2. The system flags the incident for manual review.
3. The administrator checks the original citizen-submitted information.
4. The administrator manually selects or corrects the emergency category and priority when sufficient information is available.
5. If information is insufficient, the administrator can seek clarification or keep the incident pending review.
6. The incident proceeds through the normal verification and assignment workflow once the required information is available.

An AI failure must not result in automatic deletion of an incident report.

## 8. Standardized Incident Status Values

RESQGRID uses the following standardized incident status values as defined in the API specification:

| Status | Meaning |
|---|---|
| `reported` | Incident report has been submitted. |
| `verified` | Incident has been verified. |
| `assigned` | A response team has been assigned. |
| `in_progress` | Response activities are in progress. |
| `resolved` | Incident has been resolved. |
| `rejected` | Incident report has been rejected. |
| `cancelled` | Incident has been cancelled. |

Status changes must follow authorized workflow rules.

## 9. Important Workflow Rules

- Original citizen-submitted information must be preserved.
- AI-generated classifications are recommendations and require appropriate review.
- Only authorized administrators should verify incidents and assign response teams.
- Duplicate and incomplete reports should be reviewed carefully.
- Incident status updates should be recorded.
- Personal and incident information should be handled responsibly.
- Emergency priority should be considered during verification and response coordination.
- Unauthorized users must not perform administrative or responder actions.

## 10. Overall Workflow Summary

**Citizen Reporting → AI-Assisted Classification → Admin Verification → Response-Team Assignment → Incident Progress Updates → Incident Resolution**

This workflow supports organized emergency reporting, verification and response coordination through RESQGRID.
