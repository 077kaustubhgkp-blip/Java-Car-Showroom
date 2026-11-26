<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h4 class="section-heading mb-0">My <span class="accent">Orders</span></h4>
        <a href="${ctx}/cars" class="btn btn-sm btn-outline-danger">Buy Another Car</a>
    </div>

    <c:choose>
        <c:when test="${empty orders}">
            <div class="text-center py-5 bg-white rounded-4 shadow-sm">
                <i class="bi bi-bag-x display-4 text-secondary"></i>
                <h5 class="mt-3 fw-bold">No orders yet</h5>
                <p class="text-muted small">You have not placed any orders. Explore the showroom and find your
                    dream car.</p>
                <a href="${ctx}/cars" class="btn btn-danger">Browse Cars</a>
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
                            <th>ORDERED ON</th>
                            <th>AMOUNT</th>
                            <th>PAYMENT</th>
                            <th>STATUS</th>
                            <th class="text-end">ACTION</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${orders}" var="order">
                            <tr>
                                <td class="fw-semibold">#${order.id}</td>
                                <td>
                                    <a href="${ctx}/cars/${order.car.id}" class="text-decoration-none fw-semibold text-navy">
                                        ${order.car.brand} ${order.car.model}</a>
                                    <div class="small text-muted">${order.car.year} &bull; ${order.car.color}</div>
                                </td>
                                <td class="small">${order.orderDateFormatted}</td>
                                <td class="fw-semibold">&#8377; <fmt:formatNumber value="${order.totalAmount}" pattern="#,##,##0"/></td>
                                <td><span class="small">${order.paymentMethod.displayName}</span></td>
                                <td>
                                    <span class="badge badge-status badge-${fn:toLowerCase(order.status)}">${order.status.displayName}</span>
                                </td>
                                <td class="text-end">
                                    <c:if test="${order.status == 'PENDING' or order.status == 'CONFIRMED'}">
                                        <form method="post" action="${ctx}/my-orders/${order.id}/cancel"
                                              onsubmit="return confirm('Cancel order #${order.id}?')">
                                            <button type="submit" class="btn btn-sm btn-outline-danger">Cancel</button>
                                        </form>
                                    </c:if>
                                    <c:if test="${order.status == 'DELIVERED'}">
                                        <i class="bi bi-check-circle-fill text-success me-1"></i><small class="text-muted">Completed</small>
                                    </c:if>
                                    <c:if test="${order.status == 'CANCELLED'}">
                                        <small class="text-muted">-</small>
                                    </c:if>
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
