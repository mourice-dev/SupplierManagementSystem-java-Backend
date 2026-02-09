<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

            <t:layout title="Request Form" page="requests">
                <div class="page-header">
                    <h1 class="page-title">${procurementRequest.id > 0 ? 'Edit' : 'New'} Procurement Request</h1>
                </div>

                <div class="card">
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/requests/save" method="post"
                            class="modern-form">
                            <input type="hidden" name="id" value="${procurementRequest.id}" />

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="requestNumber" class="form-label">Request Number</label>
                                    <input type="text" class="form-control" id="requestNumber" name="requestNumber"
                                        value="${procurementRequest.requestNumber}" placeholder="PR-2024-001" required>
                                </div>
                                <div class="form-group">
                                    <label for="itemName" class="form-label">Item Name</label>
                                    <input type="text" class="form-control" id="itemName" name="itemName"
                                        value="${procurementRequest.itemName}" placeholder="Enter item name" required>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="quantity" class="form-label">Quantity</label>
                                    <input type="number" class="form-control" id="quantity" name="quantity"
                                        value="${procurementRequest.quantity}" placeholder="0" required>
                                </div>
                                <div class="form-group">
                                    <label for="department" class="form-label">Department</label>
                                    <input type="text" class="form-control" id="department" name="department"
                                        value="${procurementRequest.department}" placeholder="IT, HR, Finance, etc."
                                        required>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="estimatedCost" class="form-label">Estimated Cost ($)</label>
                                    <input type="number" step="0.01" class="form-control" id="estimatedCost"
                                        name="estimatedCost" value="${procurementRequest.estimatedCost}"
                                        placeholder="0.00" required>
                                </div>
                                <div class="form-group">
                                    <label for="status" class="form-label">Status</label>
                                    <select class="form-control" id="status" name="status">
                                        <option value="Pending" ${procurementRequest.status=='Pending' ? 'selected' : ''
                                            }>Pending</option>
                                        <option value="Approved" ${procurementRequest.status=='Approved' ? 'selected'
                                            : '' }>Approved</option>
                                        <option value="Rejected" ${procurementRequest.status=='Rejected' ? 'selected'
                                            : '' }>Rejected</option>
                                    </select>
                                </div>
                            </div>

                            <div class="form-actions">
                                <button type="submit" class="btn-primary">
                                    <i class="bi bi-check-circle"></i>
                                    Save Request
                                </button>
                                <a href="${pageContext.request.contextPath}/requests" class="btn-secondary">
                                    Cancel
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </t:layout>