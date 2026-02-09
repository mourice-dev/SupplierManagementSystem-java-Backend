<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

            <t:layout title="Payment Form" page="payments">
                <div class="page-header">
                    <h1 class="page-title">${payment.id > 0 ? 'Edit' : 'New'} Payment</h1>
                </div>

                <div class="card">
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/payments/save" method="post"
                            class="modern-form">
                            <input type="hidden" name="id" value="${payment.id}" />

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="paymentNumber" class="form-label">Payment Number</label>
                                    <input type="text" class="form-control" id="paymentNumber" name="paymentNumber"
                                        value="${payment.paymentNumber}" placeholder="PAY-2024-001" required>
                                </div>
                                <div class="form-group">
                                    <label for="supplierName" class="form-label">Supplier Name</label>
                                    <input type="text" class="form-control" id="supplierName" name="supplierName"
                                        value="${payment.supplierName}" placeholder="Select supplier" required>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="amount" class="form-label">Amount ($)</label>
                                    <input type="number" step="0.01" class="form-control" id="amount" name="amount"
                                        value="${payment.amount}" placeholder="0.00" required>
                                </div>
                                <div class="form-group">
                                    <label for="paymentDate" class="form-label">Payment Date</label>
                                    <input type="date" class="form-control" id="paymentDate" name="paymentDate"
                                        value="${payment.paymentDate}" required>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="method" class="form-label">Payment Method</label>
                                    <select class="form-control" id="method" name="method">
                                        <option value="Bank Transfer" ${payment.method=='Bank Transfer' ? 'selected'
                                            : '' }>Bank Transfer</option>
                                        <option value="Credit Card" ${payment.method=='Credit Card' ? 'selected' : '' }>
                                            Credit Card</option>
                                        <option value="Check" ${payment.method=='Check' ? 'selected' : '' }>Check
                                        </option>
                                        <option value="Cash" ${payment.method=='Cash' ? 'selected' : '' }>Cash</option>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label for="status" class="form-label">Status</label>
                                    <select class="form-control" id="status" name="status">
                                        <option value="Pending" ${payment.status=='Pending' ? 'selected' : '' }>Pending
                                        </option>
                                        <option value="Processing" ${payment.status=='Processing' ? 'selected' : '' }>
                                            Processing</option>
                                        <option value="Completed" ${payment.status=='Completed' ? 'selected' : '' }>
                                            Completed</option>
                                        <option value="Failed" ${payment.status=='Failed' ? 'selected' : '' }>Failed
                                        </option>
                                    </select>
                                </div>
                            </div>

                            <div class="form-actions">
                                <button type="submit" class="btn-primary">
                                    <i class="bi bi-check-circle"></i>
                                    Save Payment
                                </button>
                                <a href="${pageContext.request.contextPath}/payments" class="btn-secondary">
                                    Cancel
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </t:layout>