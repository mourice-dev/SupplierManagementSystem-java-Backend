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
                        <input type="text" placeholder="Search orders...">
                    </div>
                    <button class="filter-btn">
                        <i class="bi bi-funnel"></i>
                        Filters
                    </button>
                </div>

                <!-- Data Table -->
                <div class="card">
                    <table class="table">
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
                                    <td>${order.orderDate}</td>
                                    <td>
                                        <div class="cell-main">$${order.totalAmount}</div>
                                    </td>
                                    <td>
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