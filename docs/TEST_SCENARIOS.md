# RESQGRID – Test Scenarios

## 1. Introduction

This document contains test scenarios for validating the RESQGRID emergency response coordination platform.

The purpose of these tests is to check incident reporting, information validation, AI-assisted classification, admin verification, response-team assignment and incident status updates.

## 2. Test Scenarios

### Test Case 01 – Valid Incident Report

- **Objective:** Verify that a citizen can submit a complete incident report.
- **Input:** Valid title, description, emergency category and location.
- **Expected Result:** The report is successfully submitted, stored and assigned the initial status `reported`.

### Test Case 02 – Missing Incident Title

- **Objective:** Check validation when the incident title is missing.
- **Input:** Description, category and location are provided, but the title is empty.
- **Expected Result:** The system displays a validation message and requests the missing title.

### Test Case 03 – Missing Incident Description

- **Objective:** Check validation when the description is missing.
- **Input:** Title, category and location are provided, but the description is empty.
- **Expected Result:** The system requests the missing description before accepting the report.

### Test Case 04 – Missing Location

- **Objective:** Verify location validation.
- **Input:** Complete incident details without a location.
- **Expected Result:** The system identifies the missing location and requests valid location information.

### Test Case 05 – Invalid Location

- **Objective:** Check how the system handles an incorrect or unrecognized location.
- **Input:** An invalid or incomplete location.
- **Expected Result:** The system indicates that the location needs correction or further verification.

### Test Case 06 – Duplicate Incident Report

- **Objective:** Check the handling of duplicate reports.
- **Input:** Two reports describing the same incident with similar details and location.
- **Expected Result:** The system flags the reports for duplicate review without automatically deleting either report.

### Test Case 07 – AI Classification Success

- **Objective:** Verify AI-assisted incident classification.
- **Input:** A report containing clear emergency information.
- **Expected Result:** The AI suggests a suitable emergency category and priority for administrative review.

### Test Case 08 – AI Classification Failure

- **Objective:** Verify the manual fallback process.
- **Input:** A report with unclear or insufficient information that the AI cannot classify reliably.
- **Expected Result:** The report is preserved and flagged for manual administrative review.

### Test Case 09 – Incorrect AI Classification

- **Objective:** Check administrative correction of AI suggestions.
- **Input:** An incident report for which the AI suggests an unsuitable category.
- **Expected Result:** The administrator can review and correct the suggested category where authorized.

### Test Case 10 – Admin Verification

- **Objective:** Verify the incident review process.
- **Input:** A submitted incident report available in the admin dashboard.
- **Expected Result:** An authorized administrator can assign an appropriate available response team, and the incident status is updated to `assigned`.

### Test Case 11 – Response-Team Assignment

- **Objective:** Check response-team assignment.
- **Input:** A verified incident requiring assistance.
- **Expected Result:** An authorized administrator can assign an appropriate available response team, and the incident status is updated to `assigned`.

### Test Case 12 – Incident Status Update

- **Objective:** Verify incident progress updates.
- **Input:** An assigned response team submits a progress update.
- **Expected Result:** The updated incident status is reflected in the system as `in_progress` when response activities begin.

### Test Case 13 – Incident Resolution

- **Objective:** Check the incident resolution process.
- **Input:** An assigned response team completes the required response and an authorized user updates the incident.
- **Expected Result:** The incident is marked as resolved and the final status is recorded as `resolved`.

### Test Case 14 – Unauthorized Administrative Action

- **Objective:** Check access control for administrative operations.
- **Input:** A user without administrative authorization attempts to verify an incident or assign a response team.
- **Expected Result:** The system rejects the unauthorized operation and ensures that only authenticated administrators can verify incidents or assign response teams.

### Test Case 15 – Original Report Information Preservation

- **Objective:** Verify that original citizen-submitted information is preserved.
- **Input:** An administrator reviews and corrects an AI-generated category or priority suggestion.
- **Expected Result:** The original submitted information remains available and is not silently overwritten.

## 3. Test Coverage Summary

| Test Area | Test Cases |
|---|---|
| Incident Reporting | TC-01 to TC-05 |
| Duplicate Handling | TC-06 |
| AI Classification | TC-07 to TC-09 |
| Admin Verification | TC-10 |
| Response-Team Assignment | TC-11 |
| Status and Resolution | TC-12 to TC-13 |
| Access Control | TC-14 |
| Data Preservation | TC-15 |
| **Total** | **15 Test Cases** |

## 4. Conclusion

These test scenarios help validate the main RESQGRID workflows and identify issues related to reporting, classification, verification, assignment and incident management.

All tests should be performed using fictional incident information in the prototype environment.
