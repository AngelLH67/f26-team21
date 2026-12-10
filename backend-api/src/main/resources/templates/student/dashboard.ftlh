
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StudyMatch | Student Dashboard</title>
    <link rel="stylesheet" href="/student/styles.css">
    <script src="https://unpkg.com/lucide@latest/dist/umd/lucide.min.js" defer></script>
</head>

<body class="dashboard-page">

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
                    <a href="/student/dashboard" class="nav-link active" aria-current="page">
                        <i data-lucide="layout-dashboard"></i>
                        Dashboard
                    </a>

                    <a href="/student/manage-courses" class="nav-link">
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
                    <strong>Dashboard</strong>
                </div>

                <a href="/student/edit-profile" class="profile-avatar"
                   aria-label="Edit your profile">
                    <i data-lucide="user-round"></i>
                </a>
            </div>

            <!-- WELCOME -->
            <section class="welcome-section">
                <span class="eyebrow">
                    <i data-lucide="sparkles"></i>
                    YOUR STUDY SPACE
                </span>

                <h1>Welcome, ${studentName}!</h1>
                <p>
                    Find your people, stay organized, and make
                    progress together. Your study journey starts here.
                </p>
            </section>

            <!-- FEATURED ACTION -->
            <section class="featured-card">
                <div class="featured-content">

                    <span class="featured-tag">
                        <i data-lucide="sparkles"></i>
                        BETTER TOGETHER
                    </span>

                    <h2>Find your study circle.</h2>

                    <p>
                        Meet students taking the same classes,
                        share ideas, and find people who make
                        learning a little easier.
                    </p>

                    <a href="/student/browse-students"
                       class="button featured-button">
                        Explore Students
                        <i data-lucide="arrow-up-right"></i>
                    </a>

                </div>

                <div class="featured-art" aria-hidden="true">
                    <div class="art-circle art-circle-one"></div>
                    <div class="art-circle art-circle-two"></div>

                    <div class="art-center">
                        <i data-lucide="users-round"></i>
                    </div>

                    <div class="art-sparkle art-sparkle-one">
                        <i data-lucide="sparkles"></i>
                    </div>

                    <div class="art-sparkle art-sparkle-two">
                        <i data-lucide="star"></i>
                    </div>
                </div>
            </section>

            <!-- WORKSPACE -->
            <section class="workspace-section">

                <div class="section-heading">
                    <div>
                        <span class="section-kicker">THE ESSENTIALS</span>
                        <h2>Your workspace</h2>
                        <p>Everything you need, all in one place.</p>
                    </div>
                </div>

                <div class="workspace-grid">

                    <a href="/student/manage-courses" class="workspace-card">
                        <span class="card-icon">
                            <i data-lucide="book-open"></i>
                        </span>

                        <span class="card-text">
                            <strong>My Courses</strong>
                            <span>Add and manage your classes.</span>
                        </span>

                        <i data-lucide="arrow-up-right" class="card-arrow"></i>
                    </a>

                    <a href="/student/browse-groups" class="workspace-card">
                        <span class="card-icon">
                            <i data-lucide="users-round"></i>
                        </span>

                        <span class="card-text">
                            <strong>Study Groups</strong>
                            <span>Discover groups for your courses.</span>
                        </span>

                        <i data-lucide="arrow-up-right" class="card-arrow"></i>
                    </a>

                    <a href="/student/availability" class="workspace-card">
                        <span class="card-icon">
                            <i data-lucide="calendar-clock"></i>
                        </span>

                        <span class="card-text">
                            <strong>My Availability</strong>
                            <span>Set the times you're free to study.</span>
                        </span>

                        <i data-lucide="arrow-up-right" class="card-arrow"></i>
                    </a>

                    <a href="/student/edit-profile" class="workspace-card">
                        <span class="card-icon">
                            <i data-lucide="user-round"></i>
                        </span>

                        <span class="card-text">
                            <strong>My Profile</strong>
                            <span>Update your student information.</span>
                        </span>

                        <i data-lucide="arrow-up-right" class="card-arrow"></i>
                    </a>

                </div>

            </section>

            <!-- GET STARTED / QUICK ACTIONS -->
            <section class="quick-section">

                <div class="section-heading">
                    <div>
                        <span class="section-kicker">MAKE IT HAPPEN</span>
                        <h2>Quick actions</h2>
                        <p>A few more ways to get connected.</p>
                    </div>
                </div>

                <div class="quick-grid">

                    <a href="/student/edit-profile" class="quick-card">
                        <span class="quick-icon">
                            <i data-lucide="user-round-plus"></i>
                        </span>
                        <span>
                            <strong>My Profile</strong>
                            <small>Update your information</small>
                        </span>
                        <i data-lucide="arrow-right" class="quick-arrow"></i>
                    </a>

                    <a href="/student/create-group" class="quick-card">
                        <span class="quick-icon">
                            <i data-lucide="users-round"></i>
                        </span>
                        <span>
                            <strong>Create a Group</strong>
                            <small>Bring classmates together</small>
                        </span>
                        <i data-lucide="arrow-right" class="quick-arrow"></i>
                    </a>

                    <a href="/student/browse-students" class="quick-card">
                        <span class="quick-icon">
                            <i data-lucide="search"></i>
                        </span>
                        <span>
                            <strong>Browse Students</strong>
                            <small>Find your study partners</small>
                        </span>
                        <i data-lucide="arrow-right" class="quick-arrow"></i>
                    </a>

                </div>
            </section>

            <footer class="dashboard-footer">
                <span>Made for students, by students.</span>
                <span>StudyMatch © 2026</span>
            </footer>

        </main>

    </div>

    <script>
        window.addEventListener("DOMContentLoaded", function () {
            if (window.lucide) {
                lucide.createIcons();
            }
        });
    </script>

</body>
</html>
