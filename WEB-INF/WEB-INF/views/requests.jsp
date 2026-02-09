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

    <div class="card">
        <div class="card-body">
            <table class="table table-hover">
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
                            <td><span class="badge bg-warning">${req.status}</span></td>
                            <td>${req.requestDate}</td>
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
