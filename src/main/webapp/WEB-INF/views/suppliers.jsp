<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:layout title="Suppliers" page="suppliers">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Suppliers</h2>
        <a href="${pageContext.request.contextPath}/suppliers/new" class="btn btn-primary">
            <i class="bi bi-plus-circle"></i> New Supplier
        </a>
    </div>

    <!-- Filter Section -->
    <div class="filter-section">
        <div class="row g-3 align-items-end">
            <div class="col-md-4">
                <label for="searchInput" class="form-label">Search</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-search"></i></span>
                    <input type="text" class="form-control" id="searchInput" placeholder="Search by name, email, phone...">
                </div>
            </div>
            <div class="col-md-3">
                <label for="statusFilter" class="form-label">Status</label>
                <select class="form-select" id="statusFilter">
                    <option value="">All Statuses</option>
                    <option value="active">Active</option>
                    <option value="inactive">Inactive</option>
                    <option value="pending">Pending</option>
                </select>
            </div>
            <div class="col-md-3">
                <button type="button" class="btn btn-clear-filters" id="clearFilters">
                    <i class="bi bi-x-circle"></i> Clear Filters
                </button>
            </div>
            <div class="col-md-2 text-end">
                <span class="results-count" id="resultsCount"></span>
            </div>
        </div>
    </div>

    <div class="card">
        <div class="card-body">
            <table class="table table-hover data-table">
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Contact Person</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="supplier" items="${suppliers}">
                        <tr>
                            <td>${supplier.name}</td>
                            <td>${supplier.contactPerson}</td>
                            <td>${supplier.email}</td>
                            <td>${supplier.phone}</td>
                            <td data-status="${supplier.status}"><span class="badge bg-success">${supplier.status}</span></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/suppliers/edit/${supplier.id}" class="btn btn-sm btn-outline-primary">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <form action="${pageContext.request.contextPath}/suppliers/delete/${supplier.id}" method="post" style="display:inline;">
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
