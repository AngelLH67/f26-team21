<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>StudyMatch | Login</title>

    <link rel="stylesheet" href="/sysadmin/auth.css">
    <link rel="stylesheet" href="/sysadmin/styles.css">
    <script src="https://unpkg.com/lucide@latest/dist/umd/lucide.min.js" defer></script>
</head>

<body class="auth-page">

    <main class="auth-container">

        <section class="auth-card">

            <div class="auth-brand">
                <span class="brand-icon">
                    <i data-lucide="sprout"></i>
                </span>
                <h1>StudyMatch</h1>
                <p>Find your people. Study together.</p>
            </div>

            <div class="auth-heading">
                <h2>Welcome!</h2>
                <p>Choose your account type to continue.</p>
            </div>

            <div class="account-options">

                <button type="button" class="account-option selected" id="studentOption"
                    onclick="selectAccount('student')">

                    <i data-lucide="graduation-cap"></i>
                    <span>Student</span>
                </button>

                <button type="button" class="account-option" id="adminOption" onclick="selectAccount('admin')">

                    <i data-lucide="shield-check"></i>
                    <span>Admin</span>
                </button>

            </div>

            <#if error??>
                <p class="login-error">${error}</p>
            </#if>
            <form id="loginForm" action="/admin/login" method="POST">

                <input type="hidden" id="accountType" name="accountType" value="student">

                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="Enter your email" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Enter your password" required>
                </div>

                <button type="submit" class="login-button">
                    Log In
                </button>

            </form>

            <div class="signup-section" id="signupSection">
                <p>New to StudyMatch?</p>
                <a href="/signup">Create an account</a>
            </div>

            <div class="admin-note" id="adminNote" hidden>
                Admin accounts are created by an authorized administrator.
            </div>

        </section>

        <p class="auth-footer">
            © 2026 StudyMatch. Better together.
        </p>

    </main>

    <script>
        function selectAccount(type) {

            document.getElementById("accountType").value = type;

            document.getElementById("studentOption")
                .classList.toggle("selected", type === "student");

            document.getElementById("adminOption")
                .classList.toggle("selected", type === "admin");

            document.getElementById("signupSection").hidden =
                type === "admin";

            document.getElementById("adminNote").hidden =
                type === "student";
        }

        window.addEventListener("load", function () {
            if (window.lucide) {
                window.lucide.createIcons();
            }
        });

        document.getElementById("loginForm").addEventListener("submit", function (event) {
            if (document.getElementById("accountType").value === "student") {
                event.preventDefault();
                alert("Student login is not available yet.");
            }
        });

    </script>

</body>

</html>