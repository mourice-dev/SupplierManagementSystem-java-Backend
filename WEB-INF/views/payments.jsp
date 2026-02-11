<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

            <t:layout title="Payments" page="payments">
                <div class="page-header">
                    <h1 class="page-title">Payments</h1>
                    <a href="${pageContext.request.contextPath}/payments/new" class="btn-primary">
                        <i class="bi bi-plus-circle"></i>
                        New Payment
                    </a>
                </div>

                <!-- Filter Bar -->
                <div class="filter-bar">
                    <div class="filter-search">
                        <i class="bi bi-search"></i>
                        <input type="text" id="searchInput" placeholder="Search payments...">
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
                            <option value="Processing">Processing</option>
                            <option value="Completed">Completed</option>
                            <option value="Failed">Failed</option>
                            <option value="Refunded">Refunded</option>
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
                                <th>Payment Number</th>
                                <th>Supplier</th>
                                <th>Amount</th>
                                <th>Payment Date</th>
                                <th>Method</th>
                                <th>Status</th>
                                <th style="text-align: right;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="payment" items="${payments}">
                                <tr>
                                    <td>
                                        <div class="cell-main">${payment.paymentNumber}</div>
                                    </td>
                                    <td>${payment.supplierName}</td>
                                    <td>
                                        <div class="cell-main">$${payment.amount}</div>
                                    </td>
                                    <td data-date="${payment.paymentDate}">${payment.paymentDate}</td>
                                    <td>${payment.method}</td>
                                    <td data-status="${payment.status}">
                                        <c:choose>
                                            <c:when test="${payment.status == 'Completed'}">
                                                <span class="badge badge-success">
                                                    <span class="badge-dot"></span>
                                                    ${payment.status}
                                                </span>
                                            </c:when>
                                            <c:when test="${payment.status == 'Processing'}">
                                                <span class="badge badge-active">
                                                    <span class="badge-dot"></span>
                                                    ${payment.status}
                                                </span>
                                            </c:when>
                                            <c:when test="${payment.status == 'Pending'}">
                                                <span class="badge badge-pending">
                                                    <span class="badge-dot"></span>
                                                    ${payment.status}
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-inactive">
                                                    <span class="badge-dot"></span>
                                                    ${payment.status}
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td style="text-align: right;">
                                        <a href="${pageContext.request.contextPath}/payments/edit/${payment.id}"
                                            class="btn btn-sm btn-outline-primary">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <form action="${pageContext.request.contextPath}/payments/delete/${payment.id}"
                                            method="post" style="display:inline;">
                                            <button type="submit" class="btn btn-sm btn-outline-danger"
                                                onclick="return confirm('Are you sure you want to delete this payment?')">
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