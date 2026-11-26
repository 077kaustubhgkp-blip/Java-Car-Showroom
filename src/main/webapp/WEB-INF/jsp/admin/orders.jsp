<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container">
    <h4 class="section-heading mb-3">Manage <span class="accent">Orders</span></h4>

    <!-- Status filter tabs -->
    <div class="d-flex flex-wrap gap-2 mb-4">
        <a href="${ctx}/admin/orders" class="btn btn-sm ${empty selectedStatus ? 'btn-danger' : 'btn-outline-dark'}">
            All (${fn:length(orders)})</a>
        <c:forEach items="${allStatuses}" var="st">
            <a href="${ctx}/admin/orders?status=${st}"
               class="btn btn-sm ${selectedStatus == st.name() ? 'btn-danger' : 'btn-outline-dark'}">
                ${st.displayName} (${statusCounts[st.displayName]})
            </a>
        </c:forEach>
    </div>

    <c:choose>
        <c:when test="${empty orders}">
            <div class="text-center py-5 bg-white rounded-4 shadow-sm">
                <i class="bi bi-inbox display-4 text-secondary"></i>
                <h5 class="mt-3 fw-bold">No orders in this view</h5>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card border-0 shadow-sm rounded-4 table-clean">
                <div class="table-responsive">
                    <table class="table align-middle mb-0">
                        <thead>
                        <tr>
                            <th>ORDER</th>
                            <th>CAR</th>
                            <th>CUSTOMER</th>
                            <th>CONTACT</th>
                            <th>AMOUNT</th>
                            <th>PAYMENT</th>
                            <th>DATE</th>
                            <th>STATUS</th>
                            <th class="text-end">UPDATE STATUS</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${orders}" var="order">
                            <tr>
                                <td class="fw-semibold">#${order.id}</td>
                                <td class="small">${order.car.brand} ${order.car.model}</td>
                                <td class="small">
                                    ${order.customerName}
                                    <div class="text-muted" style="font-size: 0.72rem;">${order.address}</div>
                                </td>
                                <td class="small">${order.customerPhone}</td>
                                <td class="fw-semibold">&#8377; <fmt:formatNumber value="${order.totalAmount}" pattern="#,##,##0"/></td>
                                <td class="small">${order.paymentMethod.displayName}</td>
                                <td class="small">${order.orderDateFormatted}</td>
                                <td><span class="badge badge-status badge-${fn:toLowerCase(order.status)}">${order.status.displayName}</span></td>
                                <td class="text-end">
                                    <form method="post" action="${ctx}/admin/orders/${order.id}/status" class="d-flex gap-1 justify-content-end">
                                        <select name="newStatus" class="form-select form-select-sm" style="width: 130px;">
                                            <c:forEach items="${allStatuses}" var="st">
                                                <option value="${st}" ${order.status == st ? 'selected' : ''}>${st.displayName}</option>
                                            </c:forEach>
                                        </select>
                                        <button type="submit" class="btn btn-sm btn-dark">Save</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jspf" %>
