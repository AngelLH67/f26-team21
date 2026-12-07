# Requirements – StudyMatch

**Project Name:** StudyMatch  
**Team:** Angel Lopez Herrera – SysAdmin, Ahnesti Lott – Customer/Student  
**Course:** CSC 340  
**Version:** 1.1  
**Date:** 2026-12-07

---

## 1. Overview

**Vision:** StudyMatch is a platform for college students who want to find compatible study partners or study groups. The system helps students connect with others taking the same courses and makes studying more convenient and collaborative.

**Glossary:**
- **Study Group:** A group of students who study together for a course or subject.
- **Course:** A college course that students can use to find other students with similar academic needs.
- **User:** A student or administrator who uses StudyMatch.
- **SysAdmin:** An administrator responsible for managing and moderating the platform.

**Primary Users / Roles:**
- **Customer/Student** — Finds compatible study partners and study groups for their courses.
- **SysAdmin** — Maintains the platform, manages course listings, views registered users, and reviews reports and inappropriate groups.

**Scope (this semester):**
1. Students can create and manage their user profiles.
2. Students can add courses and set their availability.
3. Students can browse, create, and join study groups.
4. Students can schedule and RSVP to study sessions.
5. SysAdmins can log in and log out of the administrator interface.
6. SysAdmins can add, edit, and delete course listings.
7. SysAdmins can view registered users.
8. SysAdmins can review reports submitted about users.
9. SysAdmins can remove inappropriate study groups.

**Out of scope (deferred):**
1. Integration with external college registration systems.
2. File sharing in courses or study groups.
3. Video conferencing or built-in video meetings.

> This document is requirements-level and solution-neutral. Design decisions, UI layouts, API endpoints, and database schemas are documented separately.

---

## 2. Functional Requirements (User Stories)

### 2.1 Customer/Student Stories

- **US-1 — Create a Profile**

  *Story:* As a student, I want to create a profile so that other students can learn about my study preferences.

  *Acceptance:*
  ```gherkin
  Scenario: Student creates a profile
    Given the student has an account
    When the student enters their profile information and study preferences
    Then the student's profile is created and can be viewed by other students
  ```

- **US-2 — Add Courses**

  *Story:* As a student, I want to add my courses so that I can find students taking the same classes.

  *Acceptance:*
  ```gherkin
  Scenario: Student adds a course
    Given the student is logged into their account
    When the student selects and adds a course
    Then the course is added to the student's profile
  ```

- **US-3 — Browse Study Groups**

  *Story:* As a student, I want to browse study groups in my courses so that I can find relevant groups.

  *Acceptance:*
  ```gherkin
  Scenario: Student browses study groups
    Given the student has added courses to their profile
    When the student views available study groups
    Then the system displays relevant study groups
  ```

- **US-4 — Create Study Groups**

  *Story:* As a student, I want to create study groups so that I can organize sessions with classmates.

  *Acceptance:*
  ```gherkin
  Scenario: Student creates a study group
    Given the student is logged into their account
    When the student enters the study group information and creates the group
    Then the new study group is available for classmates to view and join
  ```

- **US-5 — Enter Availability**

  *Story:* As a student, I want to enter my availability so that I can find sessions that fit my schedule.

  *Acceptance:*
  ```gherkin
  Scenario: Student enters availability
    Given the student is logged into their account
    When the student enters the times they are available
    Then the system saves the student's availability
  ```

### 2.2 SysAdmin Stories

- **US-6 — Remove Inappropriate Groups**

  *Story:* As an administrator, I want to remove inappropriate study groups so that the platform remains safe and relevant.

  *Acceptance:*
  ```gherkin
  Scenario: Administrator removes an inappropriate group
    Given an inappropriate study group has been reported
    When the administrator removes the group
    Then the group is no longer available on the platform
  ```

- **US-7 — Manage Course Listings**

  *Story:* As an administrator, I want to manage course listings so that students have access to accurate course information.

  *Acceptance:*
  ```gherkin
  Scenario: Administrator manages a course listing
    Given the administrator is logged into the admin interface
    When the administrator adds, edits, or deletes a course listing
    Then the course listing is updated accordingly
  ```

- **US-8 — View Registered Users**

  *Story:* As an administrator, I want to view a list of registered users so that I can review accounts on the platform.

  *Acceptance:*
  ```gherkin
  Scenario: Administrator views registered users
    Given users have registered for StudyMatch
    When the administrator opens the registered users page
    Then the system displays the registered users
  ```

- **US-9 — Review Reported Users**

  *Story:* As an administrator, I want to review reports submitted about users so that inappropriate behavior can be addressed on the platform.

  *Acceptance:*
  ```gherkin
  Scenario: Administrator reviews a reported user
    Given a user has been reported on the platform
    When the administrator opens the report
    Then the system displays the report reason and reported user's information
  ```

### 2.3 Supporting Administrator Authentication

- **Admin Login and Logout**

  *Requirement:* Administrators must be able to log in to the administrator interface and log out when finished.

  *Acceptance:*
  ```gherkin
  Scenario: Administrator logs in
    Given the administrator has valid login credentials
    When the administrator submits the login form
    Then the administrator is redirected to the admin dashboard

  Scenario: Administrator logs out
    Given the administrator is logged into the admin interface
    When the administrator selects logout
    Then the administrator's session is ended
  ```

---

## 3. Non-Functional Requirements

- **Performance:** Normal pages and search results should load within 3 seconds under normal usage conditions.
- **Availability/Reliability:** Completed valid operations should preserve saved user, course, and study group information.
- **Security/Privacy:** Administrator functionality should require administrator authentication. User account information should not be publicly exposed without permission.
- **Usability:** A new student should be able to find a course, browse study groups, and view available study partners without needing special instructions.

---

## 4. Assumptions, Constraints, and Policies

- Users are college students using StudyMatch for academic collaboration.
- Users are responsible for providing accurate information in their profiles.
- StudyMatch is intended for academic collaboration and does not replace official university systems.
- Administrator functionality is restricted to authorized administrators.

---

## 5. Milestones (Course-Aligned)

- **M1 Requirements** — Requirements document and user stories.
- **M2 High-Fidelity Prototype** — Core customer and administrator flows.
- **M3 Design** — Architecture, database schema, and API outline.
- **M4 Backend API** — Key endpoints and tests.
- **M5 Increment** — At least two use cases implemented end-to-end.
- **M6 Final** — Completed application and project documentation.

---

## 6. Change Management

- User stories are living artifacts; changes are tracked through repository issues and linked pull requests.
- Major changes to project requirements should be reflected in this SRS.
- Changes should be reviewed and approved by the project team.