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

    <div class="card">
        <div class="card-body">
            <table class="table table-hover">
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
                            <td>${payment.paymentDate}</td>
                            <td>${payment.method}</td>
                            <td><span class="badge bg-primary">${payment.status}</span></td>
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
