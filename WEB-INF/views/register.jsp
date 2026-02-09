<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Create Account - ProCureSys</title>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap"
                rel="stylesheet">
            <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
                rel="stylesheet">
            <link href="${pageContext.request.contextPath}/static/css/style.css" rel="stylesheet">
        </head>

        <body>
            <div class="auth-container">
                <div class="auth-card">

                    <!-- Header Section -->
                    <div class="auth-header">
                        <div class="auth-brand">P</div>
                        <h1 class="auth-title">Create Account</h1>
                        <p class="auth-subtitle">Register to access your procurement dashboard</p>
                    </div>

                    <!-- Form Section -->
                    <div class="auth-body">
                        <c:if test="${not empty error}">
                            <div class="alert alert-error">
                                <i class="bi bi-exclamation-circle"></i>
                                ${error}
                            </div>
                        </c:if>

                        <form class="auth-form" method="post" action="${pageContext.request.contextPath}/register">
                            <div class="form-group">
                                <label for="fullName" class="form-label">Full Name</label>
                                <div class="input-wrapper">
                                    <svg class="input-icon" xmlns="http://www.w3.org/2000/svg" fill="none"
                                        viewBox="0 0 24 24" stroke="currentColor">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                                    </svg>
                                    <input type="text" class="form-control" id="fullName" name="fullName"
                                        placeholder="Enter your full name" required>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="email" class="form-label">Email Address</label>
                                <div class="input-wrapper">
                                    <svg class="input-icon" xmlns="http://www.w3.org/2000/svg" fill="none"
                                        viewBox="0 0 24 24" stroke="currentColor">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
                                    </svg>
                                    <input type="email" class="form-control" id="email" name="email"
                                        placeholder="you@company.com" required>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="username" class="form-label">Username</label>
                                <div class="input-wrapper">
                                    <svg class="input-icon" xmlns="http://www.w3.org/2000/svg" fill="none"
                                        viewBox="0 0 24 24" stroke="currentColor">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M5.121 17.804A13.937 13.937 0 0112 16c2.5 0 4.847.655 6.879 1.804M15 10a3 3 0 11-6 0 3 3 0 016 0zm6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                                    </svg>
                                    <input type="text" class="form-control" id="username" name="username"
                                        placeholder="Choose a username" required>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="password" class="form-label">Password</label>
                                <div class="input-wrapper">
                                    <svg class="input-icon" xmlns="http://www.w3.org/2000/svg" fill="none"
                                        viewBox="0 0 24 24" stroke="currentColor">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
                                    </svg>
                                    <input type="password" class="form-control" id="password" name="password"
                                        placeholder="••••••••" required>
                                </div>
                            </div>

                            <button type="submit" class="auth-btn">
                                Create Account
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24"
                                    fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                    stroke-linejoin="round">
                                    <polyline points="9 18 15 12 9 6"></polyline>
                                </svg>
                            </button>
                        </form>

                        <div class="auth-terms">
                            By registering, you agree to our <a href="#">Terms of Service</a> and <a href="#">Privacy
                                Policy</a>.
                        </div>

                        <div class="auth-register-link">
                            Already have an account? <a href="${pageContext.request.contextPath}/login"
                                class="auth-link">Sign In</a>
                        </div>
                    </div>

                    <!-- Footer/System Status -->
                    <div class="auth-footer">
                        <div class="auth-footer-content">
                            <span class="status-dot"></span>
                            <span>System Operational • v2.4.0</span>
                        </div>
                    </div>

                </div>
            </div>
        </body>

        </html>