
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StudyMatch | My Availability</title>
    <link rel="stylesheet" href="/student/styles.css">
    <script src="https://unpkg.com/lucide@latest/dist/umd/lucide.min.js" defer></script>
</head>

<body class="dashboard-page availability-page">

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

                    <a href="/student/availability"
                       class="nav-link active" aria-current="page">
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
                    <strong>My Availability</strong>
                </div>

                <a href="/student/edit-profile" class="profile-avatar"
                   aria-label="Edit your profile">
                    <i data-lucide="user-round"></i>
                </a>
            </div>

            <!-- INTRODUCTION -->
            <section class="availability-heading">
                <span class="eyebrow">
                    <i data-lucide="sparkles"></i>
                    YOUR TIME, YOUR WAY
                </span>

                <h1>Make time for better studying.</h1>

                <p>
                    Share when you're free so you can find study
                    sessions that fit your schedule. A little
                    planning makes collaboration easier.
                </p>
            </section>

            <!-- WEEKLY OVERVIEW -->
            <section class="availability-overview">
                <div class="availability-overview-icon">
                    <i data-lucide="calendar-check"></i>
                </div>

                <div class="availability-overview-copy">
                    <span>YOUR WEEK AT A GLANCE</span>
                    <h2>Let's plan your study time.</h2>
                    <p>
                        Choose a start and end time for each day you're
                        available. Leave other days empty.
                    </p>
                </div>

                <div class="availability-stat">
                    <strong id="availableDayCount">0</strong>
                    <span>Days selected</span>
                </div>
            </section>

            <!-- SCHEDULE FORM -->
            <div class="availability-layout">

                <section class="availability-form-card">

                    <div class="form-card-heading">
                        <div class="form-heading-icon">
                            <i data-lucide="calendar-clock"></i>
                        </div>

                        <div>
                            <h2>Weekly availability</h2>
                            <p>Build a schedule that works for you.</p>
                        </div>
                    </div>

                    <form id="availabilityForm" method="post" action="/student/availability">
<#if successMessage??><p role="status" style="color:#526654;padding:12px">${successMessage}</p></#if>
<#if errorMessage??><p role="alert" style="color:#a94442;padding:12px">${errorMessage}</p></#if><#if legacyAvailability?has_content><p>Previously saved availability: ${legacyAvailability}. Saving below will replace this text.</p></#if>

                        <div class="availability-form-intro">
                            <span class="form-section-number">01</span>
                            <div>
                                <h3>Choose your study hours</h3>
                                <p>Monday through Friday</p>
                            </div>
                        </div>

                        <div class="availability-week">

                            <!-- MONDAY -->
                            <div class="availability-day-row" data-day="monday">
                                <div class="availability-day">
                                    <span class="day-initial">M</span>
                                    <span>Monday</span>
                                </div>

                                <div class="availability-time-fields">
                                    <div class="availability-time-field">
                                        <label for="mondayStart">From</label>
                                        <input type="time" id="mondayStart" name="mondayStart" value="${schedule['mondayStart']!''}">
                                    </div>

                                    <span class="time-separator">to</span>

                                    <div class="availability-time-field">
                                        <label for="mondayEnd">Until</label>
                                        <input type="time" id="mondayEnd" name="mondayEnd" value="${schedule['mondayEnd']!''}">
                                    </div>
                                </div>
                            </div>

                            <!-- TUESDAY -->
                            <div class="availability-day-row" data-day="tuesday">
                                <div class="availability-day">
                                    <span class="day-initial">T</span>
                                    <span>Tuesday</span>
                                </div>

                                <div class="availability-time-fields">
                                    <div class="availability-time-field">
                                        <label for="tuesdayStart">From</label>
                                        <input type="time" id="tuesdayStart" name="tuesdayStart" value="${schedule['tuesdayStart']!''}">
                                    </div>

                                    <span class="time-separator">to</span>

                                    <div class="availability-time-field">
                                        <label for="tuesdayEnd">Until</label>
                                        <input type="time" id="tuesdayEnd" name="tuesdayEnd" value="${schedule['tuesdayEnd']!''}">
                                    </div>
                                </div>
                            </div>

                            <!-- WEDNESDAY -->
                            <div class="availability-day-row" data-day="wednesday">
                                <div class="availability-day">
                                    <span class="day-initial">W</span>
                                    <span>Wednesday</span>
                                </div>

                                <div class="availability-time-fields">
                                    <div class="availability-time-field">
                                        <label for="wednesdayStart">From</label>
                                        <input type="time" id="wednesdayStart" name="wednesdayStart" value="${schedule['wednesdayStart']!''}">
                                    </div>

                                    <span class="time-separator">to</span>

                                    <div class="availability-time-field">
                                        <label for="wednesdayEnd">Until</label>
                                        <input type="time" id="wednesdayEnd" name="wednesdayEnd" value="${schedule['wednesdayEnd']!''}">
                                    </div>
                                </div>
                            </div>

                            <!-- THURSDAY -->
                            <div class="availability-day-row" data-day="thursday">
                                <div class="availability-day">
                                    <span class="day-initial">T</span>
                                    <span>Thursday</span>
                                </div>

                                <div class="availability-time-fields">
                                    <div class="availability-time-field">
                                        <label for="thursdayStart">From</label>
                                        <input type="time" id="thursdayStart" name="thursdayStart" value="${schedule['thursdayStart']!''}">
                                    </div>

                                    <span class="time-separator">to</span>

                                    <div class="availability-time-field">
                                        <label for="thursdayEnd">Until</label>
                                        <input type="time" id="thursdayEnd" name="thursdayEnd" value="${schedule['thursdayEnd']!''}">
                                    </div>
                                </div>
                            </div>

                            <!-- FRIDAY -->
                            <div class="availability-day-row" data-day="friday">
                                <div class="availability-day">
                                    <span class="day-initial">F</span>
                                    <span>Friday</span>
                                </div>

                                <div class="availability-time-fields">
                                    <div class="availability-time-field">
                                        <label for="fridayStart">From</label>
                                        <input type="time" id="fridayStart" name="fridayStart" value="${schedule['fridayStart']!''}">
                                    </div>

                                    <span class="time-separator">to</span>

                                    <div class="availability-time-field">
                                        <label for="fridayEnd">Until</label>
                                        <input type="time" id="fridayEnd" name="fridayEnd" value="${schedule['fridayEnd']!''}">
                                    </div>
                                </div>
                            </div>

                        </div>

                        <p class="availability-validation" id="availabilityError"
                           role="alert" hidden></p>

                        <div class="profile-form-actions">
                            <a href="/student/dashboard" class="profile-cancel">
                                Cancel
                            </a>

                            <button type="submit" class="profile-save">
                                <i data-lucide="check"></i>
                                Save Availability
                            </button>
                        </div>

                    </form>
                </section>

                <!-- TIPS PANEL -->
                <aside class="profile-tips availability-tips">

                    <div class="tips-icon">
                        <i data-lucide="clock-3"></i>
                    </div>

                    <span class="tips-label">FIND YOUR BALANCE</span>

                    <h2>Good study habits start with a plan.</h2>

                    <p>
                        Sharing your availability makes it easier
                        to find classmates who can study when you can.
                    </p>

                    <div class="tips-divider"></div>

                    <div class="tip-item">
                        <i data-lucide="check-circle-2"></i>
                        <span>Choose times you can realistically commit to.</span>
                    </div>

                    <div class="tip-item">
                        <i data-lucide="check-circle-2"></i>
                        <span>Leave room for classes and breaks.</span>
                    </div>

                    <div class="tip-item">
                        <i data-lucide="check-circle-2"></i>
                        <span>Find study sessions that fit your week.</span>
                    </div>

                    <div class="tips-decoration" aria-hidden="true">
                        <i data-lucide="sprout"></i>
                    </div>
                </aside>
            </div>

            <!-- MATCHING SESSIONS -->
            <section class="matching-sessions-section">

                <div class="matching-section-heading">
                    <div>
                        <span class="section-kicker">STUDY TOGETHER</span>
                        <h2>Compatible study sessions</h2>
                        <p>
                            Upcoming groups that match your saved
                            study hours.
                        </p>
                    </div>

                    <span class="matching-count" id="matchingCount"
                          aria-live="polite">
                        ${matches?size} matches
                    </span>
                </div>

                <div id="sessions" class="matching-sessions-list"
                     aria-live="polite">

                    <#list matches as group>
<article class="matching-session-card"><div class="matching-session-top"><span class="matching-session-badge">${group.course}</span></div><h3>${group.name}</h3><p class="matching-session-details">${group.when} · ${group.location}</p><a class="matching-session-link" href="/student/browse-groups">Browse Study Groups →</a></article>
<#else><div class="matching-empty-state"><h3>No matching sessions just yet.</h3><p>Save your available hours or browse all study groups.</p></div></#list>
</div>

            </section>

            <footer class="dashboard-footer">
                <span>Made for students, by students.</span>
                <span>StudyMatch © 2026</span>
            </footer>

        </main>
    </div>

    <script>
window.addEventListener("DOMContentLoaded",()=>{
 if(window.lucide)lucide.createIcons();
 const form=document.getElementById("availabilityForm"),error=document.getElementById("availabilityError");
 function check(){let count=0;let valid=true;document.querySelectorAll(".availability-day-row").forEach(row=>{const day=row.dataset.day;const a=document.getElementById(day+"Start").value,b=document.getElementById(day+"End").value;const complete=Boolean(a&&b&&a<b);row.classList.toggle("day-selected",complete);if(complete)count++;if((a||b)&&!complete)valid=false;});document.getElementById("availableDayCount").textContent=count;return valid;}
 form.addEventListener("input",()=>{check();error.hidden=true;});form.addEventListener("submit",e=>{if(!check()){e.preventDefault();error.textContent="Enter both times, with the end after the start, or leave both blank.";error.hidden=false;}});check();
});
</script>

</body>
</html>
