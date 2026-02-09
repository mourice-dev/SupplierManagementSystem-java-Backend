<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:layout title="Dashboard" page="dashboard">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Dashboard</h2>
    </div>

    <div class="row g-4 mb-4">
        <c:forEach var="card" items="${statCards}">
            <div class="col-md-3">
                <div class="card stat-card">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <p class="card-text text-muted mb-1">${card.title}</p>
                                <h3 class="card-title mb-0">${card.value}</h3>
                            </div>
                            <div class="stat-icon">
                                <i class="bi ${card.icon}"></i>
                            </div>
                        </div>
                        <small class="text-success">${card.trend} from last month</small>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</t:layout>
