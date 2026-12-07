# StudyMatch Testing Plan

**Project Name:** StudyMatch  
**Version:** 2.0  
**Date:** December 7, 2026

**Purpose:**  
This document describes the test scenarios used to demonstrate and verify the StudyMatch application. The scenarios cover administrator functionality currently implemented in the system. Student functionality will be added as those features are completed by the team.

## Actors

- **Student:** A user who uses StudyMatch to find courses and connect with other students.
- **Admin:** An administrator responsible for managing users, courses, study groups, and reported content.
- **System:** The StudyMatch web application and its database.

## Use Cases

### Admin Login and Logout

1. The admin opens the StudyMatch login page.
2. The admin selects the Admin account type.
3. The admin enters their email and password.
4. The system validates the credentials.
5. The system redirects the admin to the admin dashboard.
6. The admin selects Log Out.
7. The system ends the admin session and redirects to the login page.

**Expected Outcome:** Valid credentials allow the admin to access the dashboard. Invalid credentials display an error message.

### Admin Dashboard

1. The admin logs in.
2. The system displays the admin dashboard.
3. The admin reviews the dashboard and available navigation options.
4. The admin selects an administration page from the sidebar.

**Expected Outcome:** The dashboard loads successfully and provides access to the available administration pages.

### US-6 — Admin: Remove Inappropriate Groups

1. The admin opens the Study Groups page.
2. The system displays the available study groups.
3. The admin reviews group names, associated courses, creators, and statuses.
4. The admin identifies a reported or inappropriate study group.
5. The admin removes the group.

**Expected Outcome:** The admin can view study groups and remove inappropriate groups.

### US-7 — Admin: Manage Course Listings

1. The admin opens the Course Listings page.
2. The system displays existing courses.
3. The admin selects the option to add a course.
4. The admin enters the required course information and submits the form.
5. The system saves the new course.
6. The admin edits an existing course and saves the changes.
7. The admin deletes a course when necessary.

**Expected Outcome:** The admin can view, add, edit, and delete course listings.

### US-8 — Admin: View Registered Users

1. The admin opens the Registered Users page.
2. The system displays registered student information.
3. The admin reviews student names, email addresses, roles, and registration dates.

**Expected Outcome:** The admin can view the available registered student records.

### US-9 — Admin: Review Reported Users

1. The admin opens the Reported Users page.
2. The system displays submitted reports.
3. The admin selects a report to view its details.
4. The admin reviews the report information.
5. The admin marks the report as viewed.

**Expected Outcome:** The admin can review reported users and mark reports as viewed.

### Student Use Cases

*To be completed by the student development team.*

This section will be updated to include student registration, login, profile management, course browsing, study group participation, and other implemented student features.

## CROSS-CUTTING TEST SCENARIOS (Non-Functional Requirements)

### Performance Requirements

**Scenario P1: Admin Page Response Time**

- **Setup:** StudyMatch is running under typical usage conditions.
- **Steps:**
  1. Open the admin login page.
  2. Log in and navigate to the admin dashboard.
  3. Open the Registered Users, Course Listings, Reported Users, and Study Groups pages.
  4. Observe whether the pages load within a reasonable amount of time.
- **Expected Outcome:** Admin pages load successfully without noticeable delays.

**Scenario P2: Database Operations**

- **Setup:** The application is connected to the PostgreSQL database.
- **Steps:**
  1. Add a course through the admin interface.
  2. Edit the course information.
  3. Reload the page and verify the changes.
- **Expected Outcome:** Database changes are saved and displayed correctly.

### Security & Privacy Requirements

**Scenario S1: Admin Login Validation**

- **Setup:** An admin account exists in the database.
- **Steps:**
  1. Attempt to log in using valid admin credentials.
  2. Log out.
  3. Attempt to log in using an incorrect password.
- **Expected Outcome:** Valid credentials allow access to the admin dashboard. Invalid credentials display an error message.

**Scenario S2: Session Logout**

- **Setup:** An admin is successfully logged in.
- **Steps:**
  1. Select the Log Out button.
  2. Verify that the application redirects to the login page.
- **Expected Outcome:** The admin session is ended successfully.

### Usability Requirements

**Scenario U1: Admin Navigation**

- **Setup:** An admin is logged in.
- **Steps:**
  1. Navigate through the admin sidebar.
  2. Open each available administration page.
  3. Return to the dashboard.
- **Expected Outcome:** Navigation links are understandable and lead to the correct pages.

**Scenario U2: Admin Forms**

- **Setup:** An admin is logged in.
- **Steps:**
  1. Open the Add Course page.
  2. Enter the required course information.
  3. Submit the form.
  4. Edit an existing course.
- **Expected Outcome:** Forms are understandable, accept valid information, and provide appropriate feedback after submission.