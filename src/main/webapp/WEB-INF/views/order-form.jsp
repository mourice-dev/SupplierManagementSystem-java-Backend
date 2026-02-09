<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:layout title="Order Form" page="orders">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>${order.id > 0 ? 'Edit' : 'New'} Purchase Order</h2>
    </div>

    <div class="card">
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/orders/save" method="post">
                <input type="hidden" name="id" value="${order.id}" />
                <div class="row g-3">
                    <div class="col-md-6">
                        <label for="orderNumber" class="form-label">Order Number</label>
                        <input type="text" class="form-control" id="orderNumber" name="orderNumber" value="${order.orderNumber}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="supplierName" class="form-label">Supplier Name</label>
                        <input type="text" class="form-control" id="supplierName" name="supplierName" value="${order.supplierName}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="orderDate" class="form-label">Order Date</label>
                        <input type="date" class="form-control" id="orderDate" name="orderDate" value="${order.orderDate}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="totalAmount" class="form-label">Total Amount</label>
                        <input type="number" step="0.01" class="form-control" id="totalAmount" name="totalAmount" value="${order.totalAmount}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="status" class="form-label">Status</label>
                        <select class="form-select" id="status" name="status">
                            <option value="Pending" ${order.status == 'Pending' ? 'selected' : ''}>Pending</option>
                            <option value="Approved" ${order.status == 'Approved' ? 'selected' : ''}>Approved</option>
                            <option value="Delivered" ${order.status == 'Delivered' ? 'selected' : ''}>Delivered</option>
                            <option value="Cancelled" ${order.status == 'Cancelled' ? 'selected' : ''}>Cancelled</option>
                        </select>
                    </div>
                    <div class="col-12">
                        <button type="submit" class="btn btn-primary">Save</button>
                        <a href="${pageContext.request.contextPath}/orders" class="btn btn-secondary">Cancel</a>
                    </div>
                </div>
            </form>
        </div>
    </div>
</t:layout>
