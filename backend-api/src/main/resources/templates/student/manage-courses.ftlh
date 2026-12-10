
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StudyMatch | Manage Courses</title>
    <link rel="stylesheet" href="/student/styles.css">
    <script src="https://unpkg.com/lucide@latest/dist/umd/lucide.min.js" defer></script>
</head>

<body class="dashboard-page manage-courses-page">

    <div class="app-layout">

        <!-- SIDEBAR -->
        <aside class="sidebar">

            <a href="/student/dashboard" class="brand">
                <span class="brand-icon">
                    <i data-lucide="sprout"></i>
                </span>
                <span>StudyMatch</span>
            </a>

            <div class="sidebar-content">
                <p class="sidebar-label">WORKSPACE</p>

                <nav class="sidebar-nav" aria-label="Main navigation">
                    <a href="/student/dashboard" class="nav-link">
                        <i data-lucide="layout-dashboard"></i>
                        Dashboard
                    </a>

                    <a href="/student/manage-courses"
                       class="nav-link active" aria-current="page">
                        <i data-lucide="book-open"></i>
                        My Courses
                    </a>

                    <a href="/student/browse-students" class="nav-link">
                        <i data-lucide="users-round"></i>
                        Find Students
                    </a>

                    <a href="/student/browse-groups" class="nav-link">
                        <i data-lucide="messages-square"></i>
                        Study Groups
                    </a>

                    <a href="/student/availability" class="nav-link">
                        <i data-lucide="calendar-days"></i>
                        Availability
                    </a>
                </nav>

                <p class="sidebar-label sidebar-label-spaced">
                    MY ACCOUNT
                </p>

                <nav class="sidebar-nav" aria-label="Account navigation">


                    <a href="/student/edit-profile" class="nav-link">
                        <i data-lucide="user-round-pen"></i>
                        Edit Profile
                    </a>
                <form method="post" action="/student/logout">
                    <button type="submit" class="nav-link" style="width:100%;background:transparent;border:0;cursor:pointer;text-align:left"><i data-lucide="log-out"></i> Log Out</button>
                </form>
</nav>
            </div>

            <div class="sidebar-bottom">
                <div class="sidebar-note">
                    <i data-lucide="heart-handshake"></i>
                    <p>Better together.</p>
                    <span>Find your people and make studying easier.</span>
                </div>
                <p class="sidebar-copyright">© 2026 StudyMatch</p>
            </div>

        </aside>

        <!-- MAIN CONTENT -->
        <main class="dashboard-main">

            <div class="topbar">
                <div class="breadcrumb">
                    <span>Workspace</span>
                    <i data-lucide="chevron-right"></i>
                    <strong>Manage Courses</strong>
                </div>

                <a href="/student/edit-profile" class="profile-avatar"
                   aria-label="Edit your profile">
                    <i data-lucide="user-round"></i>
                </a>
            </div>

            <!-- INTRO -->
            <section class="courses-heading">
                <span class="eyebrow">
                    <i data-lucide="sparkles"></i>
                    YOUR COURSE WORKSPACE
                </span>

                <h1>Keep your courses organized.</h1>

                <p>
                    Browse and manage the course listings available
                    on StudyMatch. A well-organized course catalog
                    makes connecting with classmates easier.
                </p>
            </section>

            <!-- OVERVIEW -->
            <section class="courses-overview">

                <div class="courses-overview-icon">
                    <i data-lucide="library-big"></i>
                </div>

                <div class="courses-overview-copy">
                    <span>MY COURSES</span>
                    <h2>Every course is a connection.</h2>
                    <p>
                        Keep course information up to date so
                        students can find their classmates.
                    </p>
                </div>

                <div class="courses-overview-count">
                    <strong id="totalCourses">${courses?size}</strong>
                    <span>Enrolled courses</span>
                </div>

            </section>

            <!-- SEARCH BAR -->
            <section class="courses-tools">

                <div class="courses-tools-heading">
                    <div class="courses-tools-icon">
                        <i data-lucide="book-open"></i>
                    </div>

                    <div>
                        <h2>Manage your courses</h2>
                        <p>Search or remove a course from your schedule.</p>
                    </div>
                </div>

                <div class="courses-tools-actions">
                    <div class="courses-search-wrap">
                        <i data-lucide="search"></i>
                        <input
                            type="search"
                            id="courseSearch"
                            aria-label="Search courses"
                            placeholder="Search courses or instructors...">
                    </div>

                    <a href="/student/add-courses" class="courses-add-button">
                        <i data-lucide="plus"></i>
                        Add Course
                    </a>
                </div>

            </section>

            <!-- COURSE LIST -->
            <section class="courses-list-section">
<#if successMessage??><p role="status" style="color:#526654;padding:12px">${successMessage}</p></#if>
<#if errorMessage??><p role="alert" style="color:#a94442;padding:12px">${errorMessage}</p></#if>

                <div class="courses-results-heading">
                    <div>
                        <span class="section-kicker">
                            YOUR ENROLLED COURSES
                        </span>
                        <h2>My courses</h2>
                        <p>View the classes you have added.</p>
                    </div>

                    <span class="courses-results-count"
                          id="visibleCourseCount"
                          aria-live="polite">
                        ${courses?size} courses
                    </span>
                </div>

                <div class="managed-courses-grid" id="courseList">
                    <#list courses as course>
<article class="managed-course-card" data-search="${course.number} ${course.name} ${course.instructor}">
<div class="managed-course-top"><span class="managed-course-icon"><i data-lucide="book-open"></i></span><span class="managed-course-badge">${course.number}</span></div>
<h3>${course.name}</h3><p class="managed-course-code">${course.number}</p>
<div class="managed-course-divider"></div><div class="managed-course-instructor"><span>INSTRUCTOR</span><strong>${course.instructor}</strong></div>
<div class="managed-course-actions"><form method="post" action="/student/manage-courses/remove" onsubmit="return confirm('Remove this course from your schedule?')">
<input type="hidden" name="courseId" value="${course.id?c}"><button type="submit" class="course-remove-button">Remove</button></form></div>
</article>
</#list>
                </div>

                <div class="courses-empty-state" id="noCourses" hidden>
                    <span class="courses-empty-icon">
                        <i data-lucide="search-x"></i>
                    </span>
                    <h3>No courses found</h3>
                    <p>Try a different search to find a course.</p>
                    <button type="button" id="clearCourseSearch">
                        Clear Search
                    </button>
                </div>

            </section>

            <!-- BOTTOM BANNER -->
            <section class="courses-bottom-banner">

                <div class="courses-bottom-icon">
                    <i data-lucide="plus-circle"></i>
                </div>

                <div>
                    <h2>Have another course to add?</h2>
                    <p>
                        Add another class to your schedule.
                    </p>
                </div>

                <a href="/student/add-courses" class="courses-bottom-link">
                    Add a Course
                    <i data-lucide="arrow-up-right"></i>
                </a>

            </section>

            <footer class="dashboard-footer">
                <span>Made for students, by students.</span>
                <span>StudyMatch © 2026</span>
            </footer>

        </main>
    </div>

    <script>
window.addEventListener("DOMContentLoaded", () => {
 if(window.lucide) lucide.createIcons();
 const input=document.getElementById("courseSearch");
 const cards=document.querySelectorAll(".managed-course-card");
 function filter(){let count=0;cards.forEach(c=>{c.hidden=!c.dataset.search.toLowerCase().includes(input.value.trim().toLowerCase());if(!c.hidden)count++;});document.getElementById("visibleCourseCount").textContent=count+(count===1?" course":" courses");document.getElementById("noCourses").hidden=count!==0;}
 input.addEventListener("input",filter);document.getElementById("clearCourseSearch").addEventListener("click",()=>{input.value="";filter();});filter();
});
</script>

</body>
</html>
