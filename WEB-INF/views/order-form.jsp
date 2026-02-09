<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

            <t:layout title="Order Form" page="orders">
                <div class="page-header">
                    <h1 class="page-title">${order.id > 0 ? 'Edit' : 'New'} Purchase Order</h1>
                </div>

                <div class="card">
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/orders/save" method="post" class="modern-form">
                            <input type="hidden" name="id" value="${order.id}" />

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="orderNumber" class="form-label">Order Number</label>
                                    <input type="text" class="form-control" id="orderNumber" name="orderNumber"
                                        value="${order.orderNumber}" placeholder="PO-2024-001" required>
                                </div>
                                <div class="form-group">
                                    <label for="supplierName" class="form-label">Supplier Name</label>
                                    <input type="text" class="form-control" id="supplierName" name="supplierName"
                                        value="${order.supplierName}" placeholder="Select supplier" required>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="itemDescription" class="form-label">Item Description</label>
                                    <input type="text" class="form-control" id="itemDescription" name="itemDescription"
                                        value="${order.itemDescription}" placeholder="Enter item description" required>
                                </div>
                                <div class="form-group">
                                    <label for="quantity" class="form-label">Quantity</label>
                                    <input type="number" class="form-control" id="quantity" name="quantity"
                                        value="${order.quantity}" placeholder="0" required>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="unitPrice" class="form-label">Unit Price ($)</label>
                                    <input type="number" step="0.01" class="form-control" id="unitPrice"
                                        name="unitPrice" value="${order.unitPrice}" placeholder="0.00" required>
                                </div>
                                <div class="form-group">
                                    <label for="totalAmount" class="form-label">Total Amount ($)</label>
                                    <input type="number" step="0.01" class="form-control" id="totalAmount"
                                        name="totalAmount" value="${order.totalAmount}" placeholder="0.00" required>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="orderDate" class="form-label">Order Date</label>
                                    <input type="date" class="form-control" id="orderDate" name="orderDate"
                                        value="${order.orderDate}" required>
                                </div>
                                <div class="form-group">
                                    <label for="deliveryDate" class="form-label">Expected Delivery Date</label>
                                    <input type="date" class="form-control" id="deliveryDate" name="deliveryDate"
                                        value="${order.deliveryDate}">
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="status" class="form-label">Status</label>
                                    <select class="form-control" id="status" name="status">
                                        <option value="Pending" ${order.status=='Pending' ? 'selected' : '' }>Pending
                                        </option>
                                        <option value="Shipped" ${order.status=='Shipped' ? 'selected' : '' }>Shipped
                                        </option>
                                        <option value="Delivered" ${order.status=='Delivered' ? 'selected' : '' }>
                                            Delivered</option>
                                        <option value="Cancelled" ${order.status=='Cancelled' ? 'selected' : '' }>
                                            Cancelled</option>
                                    </select>
                                </div>
                                <div class="form-group"></div>
                            </div>

                            <div class="form-actions">
                                <button type="submit" class="btn-primary">
                                    <i class="bi bi-check-circle"></i>
                                    Save Order
                                </button>
                                <a href="${pageContext.request.contextPath}/orders" class="btn-secondary">
                                    Cancel
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </t:layout>