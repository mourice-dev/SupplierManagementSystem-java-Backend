<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

            <t:layout title="Dashboard" page="dashboard">
                <div class="page-header">
                    <h1 class="page-title">Overview</h1>
                    <span class="page-subtitle">Last updated: Just now</span>
                </div>

                <!-- Stats Grid -->
                <div class="stats-grid">
                    <c:forEach var="card" items="${statCards}">
                        <div class="stat-card">
                            <div class="stat-card-header">
                                <div class="stat-card-info">
                                    <h3>${card.title}</h3>
                                    <p class="stat-card-value">${card.value}</p>
                                </div>
                                <div class="stat-icon blue">
                                    <i class="bi ${card.icon}"></i>
                                </div>
                            </div>
                            <div class="stat-card-footer">
                                <span class="stat-change positive">
                                    <i class="bi bi-arrow-up-right"></i>
                                    ${card.trend}
                                </span>
                                <span class="stat-period">vs last month</span>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <!-- Recent Activity Section -->
                <div class="grid-3">
                    <div class="card">
                        <div class="card-body">
                            <h3 class="card-title">Recent Procurement Requests</h3>
                            <div class="recent-item">
                                <div class="recent-item-left">
                                    <div class="recent-item-icon">PR</div>
                                    <div>
                                        <p class="recent-item-title">Office Laptops Request #2021</p>
                                        <p class="recent-item-subtitle">Requested by IT Dept</p>
                                    </div>
                                </div>
                                <span class="badge badge-pending">
                                    <span class="badge-dot"></span>
                                    Pending Approval
                                </span>
                            </div>
                            <div class="recent-item">
                                <div class="recent-item-left">
                                    <div class="recent-item-icon">PR</div>
                                    <div>
                                        <p class="recent-item-title">Office Chairs Request #2022</p>
                                        <p class="recent-item-subtitle">Requested by Admin Dept</p>
                                    </div>
                                </div>
                                <span class="badge badge-pending">
                                    <span class="badge-dot"></span>
                                    Pending Approval
                                </span>
                            </div>
                            <div class="recent-item">
                                <div class="recent-item-left">
                                    <div class="recent-item-icon">PR</div>
                                    <div>
                                        <p class="recent-item-title">Printer Cartridges #2023</p>
                                        <p class="recent-item-subtitle">Requested by All Depts</p>
                                    </div>
                                </div>
                                <span class="badge badge-success">
                                    <span class="badge-dot"></span>
                                    Approved
                                </span>
                            </div>
                        </div>
                    </div>

                    <div class="card">
                        <div class="card-body">
                            <h3 class="card-title">Quick Actions</h3>
                            <a href="${pageContext.request.contextPath}/suppliers/new" class="quick-action-btn">
                                <span>Add New Supplier</span>
                                <i class="bi bi-plus"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/orders" class="quick-action-btn">
                                <span>View Purchase Orders</span>
                                <i class="bi bi-arrow-up-right"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/payments" class="quick-action-btn">
                                <span>Review Pending Payments</span>
                                <i class="bi bi-credit-card"></i>
                            </a>
                        </div>
                    </div>
                </div>
            </t:layout>