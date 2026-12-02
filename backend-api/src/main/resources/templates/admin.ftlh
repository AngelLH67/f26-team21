<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StudyMatch | Admin Dashboard</title>

    <link rel="stylesheet" href="/student/styles.css">
    <link rel="stylesheet" href="/sysadmin/styles.css">

    <script src="https://unpkg.com/lucide@latest/dist/umd/lucide.min.js" defer></script>
</head>

<body class="dashboard-page admin-page">

    <div class="app-layout">

        <aside class="sidebar">

            <a href="/admin" class="brand">
                <span class="brand-icon">
                    <i data-lucide="sprout"></i>
                </span>
                <span>StudyMatch</span>
            </a>

            <div class="sidebar-content">

                <p class="sidebar-label">ADMIN WORKSPACE</p>

                <nav class="sidebar-nav" aria-label="Admin navigation">

                    <a href="/admin" class="nav-link active" aria-current="page">
                        <i data-lucide="layout-dashboard"></i>
                        Overview
                    </a>

                    <a href="/registered-users" class="nav-link">
                        <i data-lucide="users-round"></i>
                        Registered Users
                    </a>

                    <a href="/courses" class="nav-link">
                        <i data-lucide="book-open"></i>
                        Course Listings
                    </a>

                    <a href="/study-groups" class="nav-link">
                        <i data-lucide="messages-square"></i>
                        Study Groups
                    </a>

                    <a href="/reported-users" class="nav-link">
                        <i data-lucide="shield-alert"></i>
                        Reported Users
                    </a>

                </nav>

                <p class="sidebar-label sidebar-label-spaced">
                    QUICK ACTIONS
                </p>

                <nav class="sidebar-nav">
                    <a href="/courses/new" class="nav-link">
                        <i data-lucide="plus-circle"></i>
                        Add Course
                    </a>
                </nav>

            </div>

            <div class="sidebar-bottom">
                <div class="sidebar-note">
                    <i data-lucide="shield-check"></i>
                    <p>Keeping StudyMatch safe.</p>
                    <span>
                        Support a welcoming and productive
                        study community.
                    </span>
                </div>
                <p class="sidebar-copyright">© 2026 StudyMatch</p>
            </div>

        </aside>

        <main class="dashboard-main">

            <div class="topbar">
                <div class="breadcrumb">
                    <span>Administration</span>
                    <i data-lucide="chevron-right"></i>
                    <strong>Overview</strong>
                </div>

                <div class="topbar-actions">
                    <span class="admin-account-icon" aria-label="Administrator">
                        <i data-lucide="shield-check"></i>
                    </span>

                    <form action="/admin/logout" method="POST">
                        <button type="submit" class="logout-button">
                            <i data-lucide="log-out"></i>
                            Log Out
                        </button>
                    </form>
                </div>
            </div>

            <section class="admin-welcome">
                <span class="eyebrow">
                    <i data-lucide="sparkles"></i>
                    ADMIN DASHBOARD
                </span>

                <h1>Your workspace, at a glance.</h1>

                <p>
                    Everything you need to keep StudyMatch
                    organized, welcoming, and running smoothly.
                </p>
            </section>

            <section class="admin-hero">
                <div class="admin-hero-content">

                    <span class="admin-hero-label">
                        <i data-lucide="heart-handshake"></i>
                        COMMUNITY FIRST
                    </span>

                    <h2>Help your study community thrive.</h2>

                    <p>
                        Manage course listings, support registered
                        students, and review reports to maintain
                        a positive learning environment.
                    </p>

                    <a href="/reported-users" class="admin-hero-button">
                        Review Reports
                        <i data-lucide="arrow-up-right"></i>
                    </a>

                </div>

                <div class="admin-hero-art" aria-hidden="true">
                    <div class="admin-art-circle">
                        <div class="admin-art-center">
                            <i data-lucide="shield-check"></i>
                        </div>
                    </div>
                </div>
            </section>

            <section class="admin-management-section">

                <div class="section-heading">
                    <div>
                        <span class="section-kicker">ADMIN ESSENTIALS</span>
                        <h2>Community management</h2>
                        <p>Choose an area of StudyMatch to manage.</p>
                    </div>
                </div>

                <div class="admin-management-grid">

                    <a href="/registered-users" class="admin-management-card">
                        <span class="admin-card-icon">
                            <i data-lucide="users-round"></i>
                        </span>

                        <span class="admin-card-text">
                            <strong>Registered Users</strong>
                            <span>
                                View students registered on StudyMatch
                                and their account information.
                            </span>
                        </span>

                        <span class="admin-card-action">
                            View Users
                            <i data-lucide="arrow-up-right"></i>
                        </span>
                    </a>

                    <a href="/courses" class="admin-management-card">
                        <span class="admin-card-icon">
                            <i data-lucide="book-open"></i>
                        </span>

                        <span class="admin-card-text">
                            <strong>Course Listings</strong>
                            <span>
                                Add, edit, and remove courses
                                available to students.
                            </span>
                        </span>

                        <span class="admin-card-action">
                            Manage Courses
                            <i data-lucide="arrow-up-right"></i>
                        </span>
                    </a>

                    <a href="/study-groups" class="admin-management-card">
                        <span class="admin-card-icon">
                            <i data-lucide="messages-square"></i>
                        </span>

                        <span class="admin-card-text">
                            <strong>Study Groups</strong>
                            <span>
                                Review group listings and remove
                                inappropriate content when necessary.
                            </span>
                        </span>

                        <span class="admin-card-action">
                            Manage Groups
                            <i data-lucide="arrow-up-right"></i>
                        </span>
                    </a>

                    <a href="/reported-users" class="admin-management-card">
                        <span class="admin-card-icon">
                            <i data-lucide="flag"></i>
                        </span>

                        <span class="admin-card-text">
                            <strong>Reported Users</strong>
                            <span>
                                Review submitted reports and
                                help keep the community safe.
                            </span>
                        </span>

                        <span class="admin-card-action">
                            Review Reports
                            <i data-lucide="arrow-up-right"></i>
                        </span>
                    </a>

                </div>

            </section>

            <section class="admin-bottom-banner">

                <span class="admin-bottom-icon">
                    <i data-lucide="plus-circle"></i>
                </span>

                <div>
                    <h2>Need to add a new course?</h2>
                    <p>
                        Keep the course catalog up to date
                        for the StudyMatch community.
                    </p>
                </div>

                <a href="/courses/new" class="admin-bottom-link">
                    Add Course
                    <i data-lucide="arrow-up-right"></i>
                </a>

            </section>

            <footer class="dashboard-footer">
                <span>Supporting students, one connection at a time.</span>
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
```