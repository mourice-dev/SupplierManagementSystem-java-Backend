<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:layout title="Payment Form" page="payments">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>${payment.id > 0 ? 'Edit' : 'New'} Payment</h2>
    </div>

    <div class="card">
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/payments/save" method="post">
                <input type="hidden" name="id" value="${payment.id}" />
                <div class="row g-3">
                    <div class="col-md-6">
                        <label for="paymentNumber" class="form-label">Payment Number</label>
                        <input type="text" class="form-control" id="paymentNumber" name="paymentNumber" value="${payment.paymentNumber}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="supplierName" class="form-label">Supplier Name</label>
                        <input type="text" class="form-control" id="supplierName" name="supplierName" value="${payment.supplierName}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="amount" class="form-label">Amount</label>
                        <input type="number" step="0.01" class="form-control" id="amount" name="amount" value="${payment.amount}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="paymentDate" class="form-label">Payment Date</label>
                        <input type="date" class="form-control" id="paymentDate" name="paymentDate" value="${payment.paymentDate}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="method" class="form-label">Payment Method</label>
                        <select class="form-select" id="method" name="method">
                            <option value="Bank Transfer" ${payment.method == 'Bank Transfer' ? 'selected' : ''}>Bank Transfer</option>
                            <option value="Credit Card" ${payment.method == 'Credit Card' ? 'selected' : ''}>Credit Card</option>
                            <option value="Check" ${payment.method == 'Check' ? 'selected' : ''}>Check</option>
                            <option value="Cash" ${payment.method == 'Cash' ? 'selected' : ''}>Cash</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label for="status" class="form-label">Status</label>
                        <select class="form-select" id="status" name="status">
                            <option value="Pending" ${payment.status == 'Pending' ? 'selected' : ''}>Pending</option>
                            <option value="Completed" ${payment.status == 'Completed' ? 'selected' : ''}>Completed</option>
                            <option value="Failed" ${payment.status == 'Failed' ? 'selected' : ''}>Failed</option>
                        </select>
                    </div>
                    <div class="col-12">
                        <button type="submit" class="btn btn-primary">Save</button>
                        <a href="${pageContext.request.contextPath}/payments" class="btn btn-secondary">Cancel</a>
                    </div>
                </div>
            </form>
        </div>
    </div>
</t:layout>
