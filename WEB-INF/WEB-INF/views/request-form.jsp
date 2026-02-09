<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:layout title="Request Form" page="requests">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>${request.id > 0 ? 'Edit' : 'New'} Procurement Request</h2>
    </div>

    <div class="card">
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/requests/save" method="post">
                <input type="hidden" name="id" value="${request.id}" />
                <div class="row g-3">
                    <div class="col-md-6">
                        <label for="requestNumber" class="form-label">Request Number</label>
                        <input type="text" class="form-control" id="requestNumber" name="requestNumber" value="${request.requestNumber}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="itemName" class="form-label">Item Name</label>
                        <input type="text" class="form-control" id="itemName" name="itemName" value="${request.itemName}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="quantity" class="form-label">Quantity</label>
                        <input type="number" class="form-control" id="quantity" name="quantity" value="${request.quantity}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="estimatedCost" class="form-label">Estimated Cost</label>
                        <input type="number" step="0.01" class="form-control" id="estimatedCost" name="estimatedCost" value="${request.estimatedCost}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="status" class="form-label">Status</label>
                        <select class="form-select" id="status" name="status">
                            <option value="Pending" ${request.status == 'Pending' ? 'selected' : ''}>Pending</option>
                            <option value="Approved" ${request.status == 'Approved' ? 'selected' : ''}>Approved</option>
                            <option value="Rejected" ${request.status == 'Rejected' ? 'selected' : ''}>Rejected</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label for="requestDate" class="form-label">Request Date</label>
                        <input type="date" class="form-control" id="requestDate" name="requestDate" value="${request.requestDate}" required>
                    </div>
                    <div class="col-12">
                        <button type="submit" class="btn btn-primary">Save</button>
                        <a href="${pageContext.request.contextPath}/requests" class="btn btn-secondary">Cancel</a>
                    </div>
                </div>
            </form>
        </div>
    </div>
</t:layout>
