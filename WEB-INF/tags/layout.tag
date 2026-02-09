<%@ tag description="Main Layout" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ attribute name="title" required="true" %>
<%@ attribute name="page" required="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${title} - ProCureSys</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/style.css" rel="stylesheet">
</head>
<body>
    <div class="d-flex">
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="sidebar-brand">
                <div class="sidebar-brand-icon">P</div>
                <h4>ProCure<span>Sys</span></h4>
            </div>
            
            <nav class="sidebar-nav">
                <a class="nav-link ${page == 'dashboard' ? 'active' : ''}" href="${pageContext.request.contextPath}/dashboard">
                    <i class="bi bi-speedometer2"></i>
                    Dashboard
                </a>
                <a class="nav-link ${page == 'suppliers' ? 'active' : ''}" href="${pageContext.request.contextPath}/suppliers">
                    <i class="bi bi-people"></i>
                    Suppliers
                </a>
                <a class="nav-link ${page == 'orders' ? 'active' : ''}" href="${pageContext.request.contextPath}/orders">
                    <i class="bi bi-cart3"></i>
                    Purchase Orders
                </a>
                <a class="nav-link ${page == 'requests' ? 'active' : ''}" href="${pageContext.request.contextPath}/requests">
                    <i class="bi bi-clipboard-check"></i>
                    Requests
                </a>
                <a class="nav-link ${page == 'payments' ? 'active' : ''}" href="${pageContext.request.contextPath}/payments">
                    <i class="bi bi-credit-card"></i>
                    Payments
                </a>
            </nav>
            
            <div class="sidebar-footer">
                <a class="sidebar-signout" href="${pageContext.request.contextPath}/logout">
                    <i class="bi bi-box-arrow-left"></i>
                    Sign Out
                </a>
                
                <c:if test="${not empty sessionScope.loggedInUser}">
                    <div class="sidebar-user">
                        <div class="user-avatar">
                            ${sessionScope.loggedInUser.fullName.substring(0,1)}
                        </div>
                        <div class="user-info">
                            <span class="user-name">${sessionScope.loggedInUser.fullName}</span>
                            <span class="user-role">${sessionScope.loggedInUser.role}</span>
                        </div>
                    </div>
                </c:if>
            </div>
        </aside>

        <!-- Main Content -->
        <div class="main-content">
            <!-- Top Header -->
            <header class="top-header">
                <div class="search-box">
                    <i class="bi bi-search"></i>
                    <input type="text" placeholder="Search orders, suppliers...">
                </div>
                <div class="header-actions">
                    <button class="notification-btn">
                        <i class="bi bi-bell"></i>
                        <span class="notification-badge"></span>
                    </button>
                    <a href="${pageContext.request.contextPath}/requests/new" class="btn-primary">
                        <i class="bi bi-plus-circle"></i>
                        New Request
                    </a>
                </div>
            </header>
            
            <!-- Content Area -->
            <div class="content-area">
                <jsp:doBody />
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/static/js/app.js"></script>
</body>
</html>
