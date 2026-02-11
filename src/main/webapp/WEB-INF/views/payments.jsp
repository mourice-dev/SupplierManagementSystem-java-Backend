<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:layout title="Payments" page="payments">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Payments</h2>
        <a href="${pageContext.request.contextPath}/payments/new" class="btn btn-primary">
            <i class="bi bi-plus-circle"></i> New Payment
        </a>
    </div>

    <!-- Filter Section -->
    <div class="filter-section">
        <div class="row g-3 align-items-end">
            <div class="col-md-3">
                <label for="searchInput" class="form-label">Search</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-search"></i></span>
                    <input type="text" class="form-control" id="searchInput" placeholder="Search payments...">
                </div>
            </div>
            <div class="col-md-2">
                <label for="dateFrom" class="form-label">Date From</label>
                <input type="date" class="form-control" id="dateFrom">
            </div>
            <div class="col-md-2">
                <label for="dateTo" class="form-label">Date To</label>
                <input type="date" class="form-control" id="dateTo">
            </div>
            <div class="col-md-2">
                <label for="statusFilter" class="form-label">Status</label>
                <select class="form-select" id="statusFilter">
                    <option value="">All Statuses</option>
                    <option value="pending">Pending</option>
                    <option value="completed">Completed</option>
                    <option value="failed">Failed</option>
                    <option value="refunded">Refunded</option>
                </select>
            </div>
            <div class="col-md-2">
                <button type="button" class="btn btn-clear-filters" id="clearFilters">
                    <i class="bi bi-x-circle"></i> Clear
                </button>
            </div>
            <div class="col-md-1 text-end">
                <span class="results-count" id="resultsCount"></span>
            </div>
        </div>
    </div>

    <div class="card">
        <div class="card-body">
            <table class="table table-hover data-table">
                <thead>
                    <tr>
                        <th>Payment Number</th>
                        <th>Supplier</th>
                        <th>Amount</th>
                        <th>Payment Date</th>
                        <th>Method</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="payment" items="${payments}">
                        <tr>
                            <td>${payment.paymentNumber}</td>
                            <td>${payment.supplierName}</td>
                            <td>$${payment.amount}</td>
                            <td data-date="${payment.paymentDate}">${payment.paymentDate}</td>
                            <td>${payment.method}</td>
                            <td data-status="${payment.status}"><span class="badge bg-primary">${payment.status}</span></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/payments/edit/${payment.id}" class="btn btn-sm btn-outline-primary">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <form action="${pageContext.request.contextPath}/payments/delete/${payment.id}" method="post" style="display:inline;">
                                    <button type="submit" class="btn btn-sm btn-outline-danger" onclick="return confirm('Are you sure?')">
                                        <i class="bi bi-trash"></i>
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</t:layout>
