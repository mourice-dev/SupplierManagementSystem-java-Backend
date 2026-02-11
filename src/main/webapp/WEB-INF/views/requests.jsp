<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:layout title="Procurement Requests" page="requests">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Procurement Requests</h2>
        <a href="${pageContext.request.contextPath}/requests/new" class="btn btn-primary">
            <i class="bi bi-plus-circle"></i> New Request
        </a>
    </div>

    <!-- Filter Section -->
    <div class="filter-section">
        <div class="row g-3 align-items-end">
            <div class="col-md-3">
                <label for="searchInput" class="form-label">Search</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-search"></i></span>
                    <input type="text" class="form-control" id="searchInput" placeholder="Search requests...">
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
                    <option value="approved">Approved</option>
                    <option value="rejected">Rejected</option>
                    <option value="completed">Completed</option>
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
                        <th>Request Number</th>
                        <th>Item Name</th>
                        <th>Quantity</th>
                        <th>Estimated Cost</th>
                        <th>Status</th>
                        <th>Request Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="req" items="${requests}">
                        <tr>
                            <td>${req.requestNumber}</td>
                            <td>${req.itemName}</td>
                            <td>${req.quantity}</td>
                            <td>$${req.estimatedCost}</td>
                            <td data-status="${req.status}"><span class="badge bg-warning">${req.status}</span></td>
                            <td data-date="${req.requestDate}">${req.requestDate}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/requests/edit/${req.id}" class="btn btn-sm btn-outline-primary">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <form action="${pageContext.request.contextPath}/requests/delete/${req.id}" method="post" style="display:inline;">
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
