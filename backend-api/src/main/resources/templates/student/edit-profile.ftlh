
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StudyMatch | Edit Profile</title>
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

                <p class="sidebar-label sidebar-label-spaced">
                    MY ACCOUNT
                </p>

                <nav class="sidebar-nav" aria-label="Account navigation">



                    <a href="/student/edit-profile"
                       class="nav-link active"
                       aria-current="page">
                        <i data-lucide="user-round-pen"></i>
                        Edit Profile
                    </a>


                <a href="/student/create-group" class="nav-link">
                    <i data-lucide="users"></i>
                    Create Study Group
                </a>

                <form action="/student/logout" method="POST">
                    <button type="submit" class="nav-link"
                        style="width:100%; background:transparent;
                        border:0; cursor:pointer; text-align:left;">
                        <i data-lucide="log-out"></i>
                        Log Out
                    </button>
                </form>
</nav>

            </div>

            <div class="sidebar-bottom">

                <div class="sidebar-note">
                    <i data-lucide="heart-handshake"></i>
                    <p>Better together.</p>
                    <span>
                        Find your people and make studying easier.
                    </span>
                </div>

                <p class="sidebar-copyright">
                    © 2026 StudyMatch
                </p>

            </div>

        </aside>

        <!-- MAIN CONTENT -->
        <main class="dashboard-main">

            <!-- TOP NAVIGATION -->
            <div class="topbar">

                <div class="breadcrumb">
                    <span>My Account</span>
                    <i data-lucide="chevron-right"></i>
                    <strong>Edit Profile</strong>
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
                    YOUR STUDYMATCH PROFILE
                </span>

                <h1>Make your profile yours.</h1>

                <p>
                    Things change, and that's okay! Keep your
                    information and study preferences up to date
                    so you can find the right study partners.
                </p>

            </section>

            <div class="profile-layout">

                <!-- EDIT PROFILE FORM -->
                <section class="profile-form-card">

                    <div class="form-card-heading">

                        <div class="form-heading-icon">
                            <i data-lucide="user-round-pen"></i>
                        </div>

                        <div>
                            <h2>Edit your profile</h2>
                            <p>
                                Update your details whenever you need.
                            </p>
                        </div>

                    </div>

                    <form id="editProfileForm"
                          action="/student/edit-profile"
                          method="post">

                        <input type="hidden" name="id" value="${student.id?c}">

                        <#if successMessage??>
                            <p role="status" style="color: #426D4B;">
                                ${successMessage}
                            </p>
                        </#if>

                        <#if errorMessage??>
                            <p role="alert" style="color: #A65A4B;">
                                ${errorMessage}
                            </p>
                        </#if>

                        <!-- PERSONAL DETAILS -->
                        <div class="form-section-heading">

                            <span class="form-section-number">01</span>

                            <div>
                                <h3>Personal Details</h3>
                                <p>A little bit about you.</p>
                            </div>

                        </div>

                        <div class="profile-form-grid">

                            <div class="profile-field">

                                <label for="name">Full Name</label>

                                <input
                                    type="text"
                                    id="name"
                                    name="name"
                                    value="${(student.name)!''}"
                                    autocomplete="name"
                                    required>

                            </div>

                            <div class="profile-field">
                                <label for="email">Email Address</label>
                                <input
                                    type="email"
                                    id="email"
                                    name="email"
                                    value="${(student.email)!''}"
                                    required>
                            </div>

                            <div class="profile-field">

                                <label for="major">Major</label>

                                <input
                                    type="text"
                                    id="major"
                                    name="major"
                                    value="${(student.major)!''}"
                                    required>

                            </div>

                            <div class="profile-field profile-field-full">

                                <label for="year">Class Year</label>

                            <select id="year" name="year" required>
                                <#list [
                                    "Freshman",
                                    "Sophomore",
                                    "Junior",
                                    "Senior",
                                    "Graduate Student"
                                ] as option>
                                    <option value="${option}"
                                        <#if (student.classYear!'') == option>selected</#if>>
                                        ${option}
                                    </option>
                                </#list>
                            </select>

                            </div>

                        </div>

                        <!-- STUDY PREFERENCES -->
                        <div class="form-section-heading preferences-heading">

                            <span class="form-section-number">02</span>

                            <div>
                                <h3>Study Preferences</h3>
                                <p>How do you like to learn?</p>
                            </div>

                        </div>

                        <div class="profile-form-grid">

                            <div class="profile-field">

                                <label for="studyStyle">
                                    Preferred Study Style
                                </label>


                                <select id="studyStyle" name="studyStyle" required>
                                    <#list [
                                        "Quiet / Independent",
                                        "Collaborative",
                                        "Discussion Based",
                                        "Practice Problems",
                                        "No Preference"
                                    ] as option>
                                        <option value="${option}"
                                            <#if (student.studyPreferences!'') == option>selected</#if>>
                                            ${option}
                                        </option>
                                    </#list>
                                </select>

                            </div>

                            <div class="profile-field">

                                <label for="groupSize">
                                    Preferred Group Size
                                </label>

                                <select id="groupSize" name="groupSize" required>
                                    <#list [
                                        "2-3 Students",
                                        "4-5 Students",
                                        "6+ Students",
                                        "No Preference"
                                    ] as option>
                                        <option value="${option}"
                                        <#if (student.preferredGroupSize!'') == option>selected</#if>>
                                            ${option}
                                        </option>
                                    </#list>
                            </select>

                            </div>

                            <div class="profile-field profile-field-full">

                                <label for="bio">About Me</label>

                                <textarea
                                    id="bio"
                                    name="bio"
                                    rows="5"
                                    placeholder="Tell other students about yourself and your study habits.">${(student.bio)!''}</textarea>

                                <span class="field-hint">
                                    Your introduction helps other students
                                    get to know you.
                                </span>

                            </div>

                            <div class="profile-field profile-field-full">
                                <label for="availability">Study Availability</label>

                                <textarea
                                    id="availability"
                                    name="availability"
                                    rows="3"
                                    placeholder="When are you available to study?">${(student.availability)!''}</textarea>
                            </div>

                        </div>

                        <!-- FORM ACTIONS -->
                        <div class="profile-form-actions">

                            <a href="/student/dashboard" class="profile-cancel">
                                Cancel
                            </a>

                            <button type="submit" class="profile-save">

                                <i data-lucide="check"></i>
                                Save Changes

                            </button>

                        </div>

                    </form>

                </section>

                <!-- SIDE INFORMATION PANEL -->
                <aside class="profile-tips">

                    <div class="tips-icon">
                        <i data-lucide="refresh-cw"></i>
                    </div>

                    <span class="tips-label">
                        KEEP GROWING
                    </span>

                    <h2>Your profile grows with you.</h2>

                    <p>
                        As your classes, interests, and study habits
                        change, your profile can change too.
                    </p>

                    <div class="tips-divider"></div>

                    <div class="tip-item">
                        <i data-lucide="check-circle-2"></i>
                        <span>
                            Keep your major and class year current.
                        </span>
                    </div>

                    <div class="tip-item">
                        <i data-lucide="check-circle-2"></i>
                        <span>
                            Update your preferred study style.
                        </span>
                    </div>

                    <div class="tip-item">
                        <i data-lucide="check-circle-2"></i>
                        <span>
                            Share what you're looking for in
                            a study partner.
                        </span>
                    </div>

                    <div class="tips-decoration" aria-hidden="true">
                        <i data-lucide="sprout"></i>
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
        window.addEventListener("DOMContentLoaded", function () {
            if (window.lucide) {
                lucide.createIcons();
            }
        });
    </script>

</body>

</html>
