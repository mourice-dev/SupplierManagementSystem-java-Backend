<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

            <t:layout title="Suppliers" page="suppliers">
                <div class="page-header">
                    <h1 class="page-title">Supplier Management</h1>
                    <a href="${pageContext.request.contextPath}/suppliers/new" class="btn-primary">
                        <i class="bi bi-plus-circle"></i>
                        Add Supplier
                    </a>
                </div>

                <!-- Filter Bar -->
                <div class="filter-bar">
                    <div class="filter-search">
                        <i class="bi bi-search"></i>
                        <input type="text" placeholder="Search suppliers...">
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
                                <th>Company Name</th>
                                <th>Contact Person</th>
                                <th>Email</th>
                                <th>Phone</th>
                                <th>Status</th>
                                <th style="text-align: right;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="supplier" items="${suppliers}">
                                <tr>
                                    <td>
                                        <div class="cell-main">${supplier.name}</div>
                                    </td>
                                    <td>${supplier.contactPerson}</td>
                                    <td>
                                        <div class="cell-sub">${supplier.email}</div>
                                    </td>
                                    <td>${supplier.phone}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${supplier.status == 'Active'}">
                                                <span class="badge badge-active">
                                                    <span class="badge-dot"></span>
                                                    ${supplier.status}
                                                </span>
                                            </c:when>
                                            <c:when test="${supplier.status == 'Pending'}">
                                                <span class="badge badge-pending">
                                                    <span class="badge-dot"></span>
                                                    ${supplier.status}
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-inactive">
                                                    <span class="badge-dot"></span>
                                                    ${supplier.status}
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td style="text-align: right;">
                                        <a href="${pageContext.request.contextPath}/suppliers/edit/${supplier.id}"
                                            class="btn btn-sm btn-outline-primary">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <form
                                            action="${pageContext.request.contextPath}/suppliers/delete/${supplier.id}"
                                            method="post" style="display:inline;">
                                            <button type="submit" class="btn btn-sm btn-outline-danger"
                                                onclick="return confirm('Are you sure you want to delete this supplier?')">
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