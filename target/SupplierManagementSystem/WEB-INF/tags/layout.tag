<%@ tag description="Main Layout" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ attribute name="title" required="true" %>
<%@ attribute name="page" required="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${title} - Supplier Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/style.css" rel="stylesheet">
</head>
<body>
    <div class="d-flex">
        <!-- Sidebar -->
        <nav class="sidebar d-flex flex-column p-3">
            <div class="sidebar-brand mb-4">
                <h4><i class="bi bi-box-seam"></i> SMS</h4>
            </div>
            <ul class="nav flex-column flex-grow-1">
                <li class="nav-item">
                    <a class="nav-link ${page == 'dashboard' ? 'active' : ''}" href="${pageContext.request.contextPath}/dashboard">
                        <i class="bi bi-speedometer2"></i> Dashboard
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${page == 'suppliers' ? 'active' : ''}" href="${pageContext.request.contextPath}/suppliers">
                        <i class="bi bi-people"></i> Suppliers
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${page == 'orders' ? 'active' : ''}" href="${pageContext.request.contextPath}/orders">
                        <i class="bi bi-cart"></i> Purchase Orders
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${page == 'requests' ? 'active' : ''}" href="${pageContext.request.contextPath}/requests">
                        <i class="bi bi-clipboard"></i> Requests
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${page == 'payments' ? 'active' : ''}" href="${pageContext.request.contextPath}/payments">
                        <i class="bi bi-cash"></i> Payments
                    </a>
                </li>
            </ul>
            <div class="sidebar-footer mt-auto pt-3 border-top">
                <div class="text-muted small">Supplier Management</div>
            </div>
        </nav>

        <!-- Main Content -->
        <main class="main-content flex-grow-1 p-4">
            <jsp:doBody />
        </main>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/static/js/app.js"></script>
</body>
</html>
