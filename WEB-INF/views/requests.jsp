<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

            <t:layout title="Procurement Requests" page="requests">
                <div class="page-header">
                    <h1 class="page-title">Procurement Requests</h1>
                    <a href="${pageContext.request.contextPath}/requests/new" class="btn-primary">
                        <i class="bi bi-plus-circle"></i>
                        New Request
                    </a>
                </div>

                <!-- Filter Bar -->
                <div class="filter-bar">
                    <div class="filter-search">
                        <i class="bi bi-search"></i>
                        <input type="text" placeholder="Search requests...">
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
                                <th>Request Number</th>
                                <th>Item Name</th>
                                <th>Quantity</th>
                                <th>Department</th>
                                <th>Estimated Cost</th>
                                <th>Status</th>
                                <th style="text-align: right;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="request" items="${requests}">
                                <tr>
                                    <td>
                                        <div class="cell-main">${request.requestNumber}</div>
                                    </td>
                                    <td>${request.itemName}</td>
                                    <td>${request.quantity}</td>
                                    <td>${request.department}</td>
                                    <td>
                                        <div class="cell-main">$${request.estimatedCost}</div>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${request.status == 'Approved'}">
                                                <span class="badge badge-success">
                                                    <span class="badge-dot"></span>
                                                    ${request.status}
                                                </span>
                                            </c:when>
                                            <c:when test="${request.status == 'Pending'}">
                                                <span class="badge badge-pending">
                                                    <span class="badge-dot"></span>
                                                    ${request.status}
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-inactive">
                                                    <span class="badge-dot"></span>
                                                    ${request.status}
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td style="text-align: right;">
                                        <a href="${pageContext.request.contextPath}/requests/edit/${request.id}"
                                            class="btn btn-sm btn-outline-primary">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <form action="${pageContext.request.contextPath}/requests/delete/${request.id}"
                                            method="post" style="display:inline;">
                                            <button type="submit" class="btn btn-sm btn-outline-danger"
                                                onclick="return confirm('Are you sure you want to delete this request?')">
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