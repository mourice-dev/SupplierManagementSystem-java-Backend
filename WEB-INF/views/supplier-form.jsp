<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

            <t:layout title="Supplier Form" page="suppliers">
                <div class="page-header">
                    <h1 class="page-title">${supplier.id > 0 ? 'Edit' : 'Add New'} Supplier</h1>
                </div>

                <div class="card">
                    <div class="card-body">
                        <form action="${pageContext.request.contextPath}/suppliers/save" method="post"
                            class="modern-form">
                            <input type="hidden" name="id" value="${supplier.id}" />

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="name" class="form-label">Company Name</label>
                                    <input type="text" class="form-control" id="name" name="name"
                                        value="${supplier.name}" placeholder="Enter company name" required>
                                </div>
                                <div class="form-group">
                                    <label for="contactPerson" class="form-label">Contact Person</label>
                                    <input type="text" class="form-control" id="contactPerson" name="contactPerson"
                                        value="${supplier.contactPerson}" placeholder="Enter contact name" required>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="email" class="form-label">Email</label>
                                    <input type="email" class="form-control" id="email" name="email"
                                        value="${supplier.email}" placeholder="email@company.com" required>
                                </div>
                                <div class="form-group">
                                    <label for="phone" class="form-label">Phone</label>
                                    <input type="text" class="form-control" id="phone" name="phone"
                                        value="${supplier.phone}" placeholder="+1 234 567 8900" required>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="address" class="form-label">Address</label>
                                    <input type="text" class="form-control" id="address" name="address"
                                        value="${supplier.address}" placeholder="Enter address" required>
                                </div>
                                <div class="form-group">
                                    <label for="status" class="form-label">Status</label>
                                    <select class="form-control" id="status" name="status">
                                        <option value="Active" ${supplier.status=='Active' ? 'selected' : '' }>Active
                                        </option>
                                        <option value="Pending" ${supplier.status=='Pending' ? 'selected' : '' }>Pending
                                        </option>
                                        <option value="Inactive" ${supplier.status=='Inactive' ? 'selected' : '' }>
                                            Inactive</option>
                                    </select>
                                </div>
                            </div>

                            <div class="form-actions">
                                <button type="submit" class="btn-primary">
                                    <i class="bi bi-check-circle"></i>
                                    Save Supplier
                                </button>
                                <a href="${pageContext.request.contextPath}/suppliers" class="btn-secondary">
                                    Cancel
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </t:layout>