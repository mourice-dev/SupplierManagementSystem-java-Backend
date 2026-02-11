<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

            <t:layout title="Purchase Orders" page="orders">
                <div class="page-header">
                    <h1 class="page-title">Purchase Orders</h1>
                    <a href="${pageContext.request.contextPath}/orders/new" class="btn-primary">
                        <i class="bi bi-plus-circle"></i>
                        New Order
                    </a>
                </div>

                <!-- Filter Bar -->
                <div class="filter-bar">
                    <div class="filter-search">
                        <i class="bi bi-search"></i>
                        <input type="text" id="searchInput" placeholder="Search orders...">
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">From</label>
                        <input type="date" id="dateFrom" class="filter-date">
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">To</label>
                        <input type="date" id="dateTo" class="filter-date">
                    </div>
                    <div class="filter-group">
                        <select id="statusFilter" class="filter-select">
                            <option value="">All Statuses</option>
                            <option value="Pending">Pending</option>
                            <option value="Approved">Approved</option>
                            <option value="Shipped">Shipped</option>
                            <option value="Delivered">Delivered</option>
                            <option value="Cancelled">Cancelled</option>
                        </select>
                    </div>
                    <button type="button" id="clearFilters" class="filter-btn">
                        <i class="bi bi-x-circle"></i>
                        Clear
                    </button>
                    <span id="resultsCount" class="results-count"></span>
                </div>

                <!-- Data Table -->
                <div class="card">
                    <table class="table data-table">
                        <thead>
                            <tr>
                                <th>Order Number</th>
                                <th>Supplier</th>
                                <th>Order Date</th>
                                <th>Total Amount</th>
                                <th>Status</th>
                                <th style="text-align: right;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="order" items="${orders}">
                                <tr>
                                    <td>
                                        <div class="cell-main">${order.orderNumber}</div>
                                    </td>
                                    <td>${order.supplierName}</td>
                                    <td data-date="${order.orderDate}">${order.orderDate}</td>
                                    <td>
                                        <div class="cell-main">$${order.totalAmount}</div>
                                    </td>
                                    <td data-status="${order.status}">
                                        <c:choose>
                                            <c:when test="${order.status == 'Delivered'}">
                                                <span class="badge badge-success">
                                                    <span class="badge-dot"></span>
                                                    ${order.status}
                                                </span>
                                            </c:when>
                                            <c:when test="${order.status == 'Shipped'}">
                                                <span class="badge badge-active">
                                                    <span class="badge-dot"></span>
                                                    ${order.status}
                                                </span>
                                            </c:when>
                                            <c:when test="${order.status == 'Pending'}">
                                                <span class="badge badge-pending">
                                                    <span class="badge-dot"></span>
                                                    ${order.status}
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-inactive">
                                                    <span class="badge-dot"></span>
                                                    ${order.status}
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td style="text-align: right;">
                                        <a href="${pageContext.request.contextPath}/orders/edit/${order.id}"
                                            class="btn btn-sm btn-outline-primary">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <form action="${pageContext.request.contextPath}/orders/delete/${order.id}"
                                            method="post" style="display:inline;">
                                            <button type="submit" class="btn btn-sm btn-outline-danger"
                                                onclick="return confirm('Are you sure you want to delete this order?')">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </t:layout>