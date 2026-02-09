<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:layout title="Supplier Form" page="suppliers">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>${supplier.id > 0 ? 'Edit' : 'New'} Supplier</h2>
    </div>

    <div class="card">
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/suppliers/save" method="post">
                <input type="hidden" name="id" value="${supplier.id}" />
                <div class="row g-3">
                    <div class="col-md-6">
                        <label for="name" class="form-label">Company Name</label>
                        <input type="text" class="form-control" id="name" name="name" value="${supplier.name}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="contactPerson" class="form-label">Contact Person</label>
                        <input type="text" class="form-control" id="contactPerson" name="contactPerson" value="${supplier.contactPerson}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="email" class="form-label">Email</label>
                        <input type="email" class="form-control" id="email" name="email" value="${supplier.email}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="phone" class="form-label">Phone</label>
                        <input type="text" class="form-control" id="phone" name="phone" value="${supplier.phone}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="address" class="form-label">Address</label>
                        <input type="text" class="form-control" id="address" name="address" value="${supplier.address}" required>
                    </div>
                    <div class="col-md-6">
                        <label for="status" class="form-label">Status</label>
                        <select class="form-select" id="status" name="status">
                            <option value="Active" ${supplier.status == 'Active' ? 'selected' : ''}>Active</option>
                            <option value="Inactive" ${supplier.status == 'Inactive' ? 'selected' : ''}>Inactive</option>
                        </select>
                    </div>
                    <div class="col-12">
                        <button type="submit" class="btn btn-primary">Save</button>
                        <a href="${pageContext.request.contextPath}/suppliers" class="btn btn-secondary">Cancel</a>
                    </div>
                </div>
            </form>
        </div>
    </div>
</t:layout>
