<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container">
    <h4 class="section-heading mb-3">Registered <span class="accent">Customers</span></h4>

    <div class="card border-0 shadow-sm rounded-4 table-clean">
        <div class="table-responsive">
            <table class="table align-middle mb-0">
                <thead>
                <tr>
                    <th>#</th>
                    <th>NAME</th>
                    <th>EMAIL</th>
                    <th>MOBILE</th>
                    <th>ROLE</th>
                    <th>JOINED ON</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${users}" var="user" varStatus="i">
                    <tr>
                        <td class="text-muted">${i.count}</td>
                        <td class="fw-semibold">${user.fullName}</td>
                        <td class="small">${user.email}</td>
                        <td class="small">${user.phone}</td>
                        <td><span class="badge badge-status ${user.role == 'ADMIN' ? 'badge-confirmed' : 'badge-delivered'}">${user.role.displayName}</span></td>
                        <td class="small">${user.joinedOnFormatted}</td>
                    </tr>
                </c:forEach>
                <c:if test="${empty users}">
                    <tr><td colspan="6" class="text-center text-muted py-4">No customers registered yet.</td></tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jspf" %>
