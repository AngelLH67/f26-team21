
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StudyMatch | Find Students</title>
    <link rel="stylesheet" href="/student/styles.css">
    <script src="https://unpkg.com/lucide@latest/dist/umd/lucide.min.js" defer></script>
</head>

<body class="dashboard-page students-page">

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

                    <a href="/student/manage-courses" class="nav-link">
                        <i data-lucide="book-open"></i>
                        My Courses
                    </a>

                    <a href="/student/browse-students"
                       class="nav-link active" aria-current="page">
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

                <p class="sidebar-label sidebar-label-spaced">MY ACCOUNT</p>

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
                    <strong>Find Students</strong>
                </div>

                <a href="/student/edit-profile" class="profile-avatar"
                   aria-label="Edit your profile">
                    <i data-lucide="user-round"></i>
                </a>
            </div>

            <!-- INTRODUCTION -->
            <section class="students-heading">
                <span class="eyebrow">
                    <i data-lucide="sparkles"></i>
                    FIND YOUR PEOPLE
                </span>

                <h1>Better together.</h1>

                <p>
                    Great study sessions start with great connections.
                    Discover classmates who share your courses,
                    study habits, and goals.
                </p>
            </section>

            <!-- SEARCH AND FILTERS -->
            <section class="student-search-panel"
                     aria-label="Find study partners">

                <div class="student-search-title">
                    <div class="search-heading-icon">
                        <i data-lucide="search"></i>
                    </div>

                    <div>
                        <h2>Discover study partners</h2>
                        <p>Find someone who matches your study style.</p>
                    </div>
                </div>

                <div class="student-filters">

                    <div class="student-search-field">
                        <label for="studentSearch">Search students</label>

                        <div class="search-input-wrap">
                            <i data-lucide="search"></i>
                            <input
                                type="search"
                                id="studentSearch"
                                placeholder="Search by name, major, or study style...">
                        </div>
                    </div>

                    <div class="student-course-field">
                        <label for="course">Filter by course</label>

                        <select id="course"><option value="all">All Courses</option>
<#list courses as course><option value="${course.id?c}">${course.number} - ${course.name}</option></#list></select>
                    </div>

                </div>

            </section>

            <!-- STUDENT RESULTS -->
            <section class="students-results">

                <div class="student-results-heading">
                    <div>
                        <span class="section-kicker">YOUR COMMUNITY</span>
                        <h2>Meet your classmates</h2>
                        <p>Explore students and their study preferences.</p>
                    </div>

                    <span class="results-count" id="resultsCount"
                          aria-live="polite">
                        ${students?size} students
                    </span>
                </div>

                <div class="student-grid" id="studentList">

                    <#list students as person>
<article class="student-profile-card" data-course="${person.courseIds}" data-search="${person.name} ${person.major} ${person.style} ${person.availability} ${person.courseLabel}">
<div class="student-card-top"><div class="student-initials">${person.initials}</div><span class="student-course-badge">${person.courseLabel}</span></div>
<h3>${person.name}</h3><p class="student-major">${person.major}</p><div class="student-card-divider"></div>
<div class="student-detail"><span class="student-detail-icon"><i data-lucide="book-open"></i></span><div><small>Study style</small><strong>${person.style}</strong></div></div>
<div class="student-detail"><span class="student-detail-icon"><i data-lucide="calendar-days"></i></span><div><small>Availability</small><strong>${person.availability}</strong></div></div>
<button type="button" class="view-student-button" data-name="${person.name}" data-major="${person.major}" data-course-label="${person.courseLabel}" data-style="${person.style}" data-availability="${person.availability}">View Profile <i data-lucide="arrow-up-right"></i></button>
</article>
</#list>
</div>

                <!-- NO MATCHES -->
                <div class="student-empty-state" id="noStudents"
                     hidden>
                    <div class="empty-state-icon">
                        <i data-lucide="search-x"></i>
                    </div>
                    <h3>No students found</h3>
                    <p>
                        Try another search or select a different course.
                    </p>
                    <button type="button" id="clearFilters">
                        Clear filters
                    </button>
                </div>

            </section>

            <!-- BOTTOM BANNER -->
            <section class="student-bottom-banner">
                <div class="student-banner-icon">
                    <i data-lucide="users-round"></i>
                </div>
                <div>
                    <h2>Want to bring everyone together?</h2>
                    <p>Create a study group and start collaborating.</p>
                </div>
                <a href="/student/create-group" class="student-banner-link">
                    Create a Group
                    <i data-lucide="arrow-right"></i>
                </a>
            </section>

            <footer class="dashboard-footer">
                <span>Made for students, by students.</span>
                <span>StudyMatch © 2026</span>
            </footer>

        </main>

    </div>

    <!-- PROFILE PREVIEW DIALOG -->
    <dialog id="studentDialog" class="student-dialog"
            aria-labelledby="dialogName">

        <button type="button" class="dialog-close" id="closeDialog"
                aria-label="Close profile">
            <i data-lucide="x"></i>
        </button>

        <div class="dialog-avatar" id="dialogAvatar"></div>
        <span class="dialog-eyebrow">STUDENT PROFILE</span>
        <h2 id="dialogName"></h2>
        <p id="dialogMajor" class="dialog-major"></p>

        <div class="dialog-divider"></div>

        <dl class="dialog-details">
            <div>
                <dt>Course</dt>
                <dd id="dialogCourse"></dd>
            </div>
            <div>
                <dt>Study Style</dt>
                <dd id="dialogStyle"></dd>
            </div>
            <div>
                <dt>Availability</dt>
                <dd id="dialogAvailability"></dd>
            </div>
        </dl>

        <p class="dialog-note">
            StudyMatch student profile.
        </p>

        <button type="button" class="dialog-done" id="doneDialog">
            Done
        </button>
    </dialog>

    <script>
        window.addEventListener("DOMContentLoaded", function () {
            if (window.lucide) {
                lucide.createIcons();
            }

            const searchInput = document.getElementById("studentSearch");
            const courseSelect = document.getElementById("course");
            const cards = document.querySelectorAll(".student-profile-card");
            const resultsCount = document.getElementById("resultsCount");
            const emptyState = document.getElementById("noStudents");
            const clearFilters = document.getElementById("clearFilters");

            function filterStudents() {
                const search = searchInput.value.trim().toLowerCase();
                const course = courseSelect.value;
                let visible = 0;

                cards.forEach(function (card) {
                    const matchesSearch =
                        card.dataset.search.toLowerCase().includes(search);

                    const matchesCourse =
                        course === "all" || card.dataset.course.split(" ").includes(course);

                    const show = matchesSearch && matchesCourse;
                    card.hidden = !show;

                    if (show) {
                        visible++;
                    }
                });

                resultsCount.textContent =
                    visible + (visible === 1 ? " student" : " students");

                emptyState.hidden = visible !== 0;
            }

            searchInput.addEventListener("input", filterStudents);
            courseSelect.addEventListener("change", filterStudents);

            clearFilters.addEventListener("click", function () {
                searchInput.value = "";
                courseSelect.value = "all";
                filterStudents();
                searchInput.focus();
            });

            const dialog = document.getElementById("studentDialog");
            const closeDialog = document.getElementById("closeDialog");
            const doneDialog = document.getElementById("doneDialog");

            document.querySelectorAll(".view-student-button")
                .forEach(function (button) {
                    button.addEventListener("click", function () {
                        const info = button.dataset;

                        document.getElementById("dialogName")
                            .textContent = info.name;

                        document.getElementById("dialogMajor")
                            .textContent = info.major;

                        document.getElementById("dialogCourse")
                            .textContent = info.courseLabel;

                        document.getElementById("dialogStyle")
                            .textContent = info.style;

                        document.getElementById("dialogAvailability")
                            .textContent = info.availability;

                        document.getElementById("dialogAvatar")
                            .textContent = info.name
                                .trim().split(/\s+/).filter(Boolean)
                                .map(word => word[0])
                                .join("")
                                .slice(0, 2);

                        dialog.showModal();
                    });
                });

            closeDialog.addEventListener("click", function () {
                dialog.close();
            });

            doneDialog.addEventListener("click", function () {
                dialog.close();
            });

            dialog.addEventListener("click", function (event) {
                if (event.target === dialog) {
                    dialog.close();
                }
            });

            filterStudents();
        });
    </script>

</body>
</html>
