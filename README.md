# StudyMatch

## Team Members
- Angel Lopez Herrera
- Ahnesti Lott

## Project Description

StudyMatch is a web application designed to help college students connect with compatible study partners and groups. Students can use the platform to find classmates, organize study groups, and coordinate study sessions based on their courses, availability, and study preferences.

The application also includes an administrator interface that allows administrators to manage course listings, view registered users, review reported users, and moderate inappropriate study groups.

## Technologies Used

- **Backend:** Java, Spring Boot
- **Frontend:** HTML, CSS, JavaScript, and FreeMarker templates
- **Database:** PostgreSQL
- **Build Tool:** Maven

## Application Functions

### 1. Student

Students use StudyMatch to connect with other students and organize their studying.

1. **Create and Modify Profile:** Students can create and update their profiles, including their names, study preferences, and availability.
2. **Add and Remove Courses:** Students can manage the courses associated with their accounts.
3. **Browse Study Partners and Groups:** Students can find other students and study groups associated with their courses.
4. **Create or Join Study Groups:** Students can create study groups and participate in existing groups.
5. **Schedule and View Study Sessions:** Students can view scheduled study sessions and RSVP to participate.


### 2. System Administrator

Administrators manage and moderate the StudyMatch platform.

1. **Admin Authentication:** Administrators can log in and log out of the administration interface.
2. **Manage Course Listings:** Administrators can add, edit, view, and delete course listings.
3. **View Registered Users:** Administrators can view registered student information.
4. **Review Reported Users:** Administrators can view submitted reports and mark reports as viewed.
5. **Remove Inappropriate Groups:** Administrators can view study groups and remove inappropriate groups.

## Project Structure

The project is organized into separate folders to keep the application components organized.

- **backend-api/** – Contains the Spring Boot application and backend implementation.
  - **src/main/java/** – Contains Java source code, including controllers, models, repositories, and services.
  - **src/main/resources/templates/** – Contains FreeMarker HTML templates used to render application pages.
  - **src/main/resources/static/** – Contains static frontend resources such as CSS, JavaScript, and images.
  - **docs/** – Contains project documentation, including the testing plan.
  - **pom.xml** – Contains Maven dependencies and project configuration.

- **docs/** – Contains additional project-level documentation, such as the Software Requirements Specification (SRS) and UML class diagram, if maintained at the repository root.

## Running the Application

1. Clone the repository.
2. Open the `backend-api` directory.
3. Configure the PostgreSQL database connection using the application's configuration.
4. Run the application using the Maven wrapper:

   ```bash
   .\mvnw.cmd spring-boot:run
   ```

5. Open the application in your browser at:

   `http://localhost:8080`

