
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StudyMatch | Add Course</title>
    <link rel="stylesheet" href="/student/styles.css">
    <script src="https://unpkg.com/lucide@latest/dist/umd/lucide.min.js" defer></script>
</head>

<body class="dashboard-page profile-page">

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
                       class="nav-link active"
                       aria-current="page">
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
                    <strong>My Courses</strong>
                </div>

                <a href="/student/edit-profile"
                   class="profile-avatar"
                   aria-label="Edit your profile">
                    <i data-lucide="user-round"></i>
                </a>
            </div>

            <!-- PAGE HEADING -->
            <section class="profile-heading">
                <span class="eyebrow">
                    <i data-lucide="sparkles"></i>
                    YOUR ACADEMIC JOURNEY
                </span>

                <h1>Let's build your course list.</h1>

                <p>
                    Add your classes to StudyMatch and make it easier
                    to connect with students who are learning
                    the same things as you.
                </p>
            </section>

            <div class="profile-layout">

                <!-- COURSE FORM -->
                <section class="profile-form-card">

                    <div class="form-card-heading">
                        <div class="form-heading-icon">
                            <i data-lucide="book-open"></i>
                        </div>

                        <div>
                            <h2>Add a course</h2>
                            <p>Select a class from the course catalog.</p>
                        </div>
                    </div>

                    <form id="addCourseForm" method="post" action="/student/add-courses">
<#if successMessage??><p role="status" style="color:#526654;padding:12px">${successMessage}</p></#if>
<#if errorMessage??><p role="alert" style="color:#a94442;padding:12px">${errorMessage}</p></#if>
<div class="profile-form-grid"><div class="profile-field profile-field-full">
<label for="courseId">Choose a course</label>
<select id="courseId" name="courseId" required>
<option value="">Select a course</option>
<#list courses as course><option value="${course.id?c}">${course.number} - ${course.name} (${course.instructor})</option></#list>
</select></div></div>
<#if courses?size == 0><p>No additional courses are available. Ask an admin to add courses to the catalog.</p></#if>
<div class="profile-form-actions"><a href="/student/manage-courses" class="profile-cancel">Cancel</a>
<button type="submit" class="profile-save" <#if courses?size == 0>disabled</#if>><i data-lucide="plus"></i> Add Course</button></div>
</form>

                </section>

                <!-- SIDE PANEL -->
                <aside class="profile-tips">

                    <div class="tips-icon">
                        <i data-lucide="graduation-cap"></i>
                    </div>

                    <span class="tips-label">LEARN TOGETHER</span>

                    <h2>Every class is a new connection.</h2>

                    <p>
                        StudyMatch helps students find classmates
                        taking the same courses, making it easier
                        to learn together.
                    </p>

                    <div class="tips-divider"></div>

                    <div class="tip-item">
                        <i data-lucide="check-circle-2"></i>
                        <span>Keep course names and numbers accurate.</span>
                    </div>

                    <div class="tip-item">
                        <i data-lucide="check-circle-2"></i>
                        <span>Add instructor information when available.</span>
                    </div>

                    <div class="tip-item">
                        <i data-lucide="check-circle-2"></i>
                        <span>Connect with students in your classes.</span>
                    </div>

                    <div class="tips-decoration" aria-hidden="true">
                        <i data-lucide="book-open"></i>
                    </div>

                </aside>

            </div>

            <!-- FOOTER -->
            <footer class="dashboard-footer">
                <span>Made for students, by students.</span>
                <span>StudyMatch © 2026</span>
            </footer>

        </main>

    </div>

    <script>
window.addEventListener("DOMContentLoaded", () => { if (window.lucide) lucide.createIcons(); });
</script>

</body>
</html>
