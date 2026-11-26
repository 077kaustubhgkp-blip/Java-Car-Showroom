<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container">
    <h4 class="section-heading mb-3">Test Drive <span class="accent">Bookings</span></h4>

    <c:choose>
        <c:when test="${empty bookings}">
            <div class="text-center py-5 bg-white rounded-4 shadow-sm">
                <i class="bi bi-calendar-x display-4 text-secondary"></i>
                <h5 class="mt-3 fw-bold">No test drive requests yet</h5>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card border-0 shadow-sm rounded-4 table-clean">
                <div class="table-responsive">
                    <table class="table align-middle mb-0">
                        <thead>
                        <tr>
                            <th>BOOKING</th>
                            <th>CAR</th>
                            <th>CUSTOMER</th>
                            <th>MOBILE</th>
                            <th>PREFERRED DATE</th>
                            <th>TIME SLOT</th>
                            <th>STATUS</th>
                            <th class="text-end">UPDATE STATUS</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${bookings}" var="booking">
                            <tr>
                                <td class="fw-semibold">#${booking.id}</td>
                                <td class="small">${booking.car.brand} ${booking.car.model}</td>
                                <td class="small">${booking.name}</td>
                                <td class="small">${booking.phone}</td>
                                <td class="small">${booking.preferredDateFormatted}</td>
                                <td class="small">${booking.timeSlot}</td>
                                <td><span class="badge badge-status badge-${fn:toLowerCase(booking.status)}">${booking.status.displayName}</span></td>
                                <td class="text-end">
                                    <form method="post" action="${ctx}/admin/test-drives/${booking.id}/status" class="d-flex gap-1 justify-content-end">
                                        <select name="newStatus" class="form-select form-select-sm" style="width: 130px;">
                                            <c:forEach items="${allStatuses}" var="st">
                                                <option value="${st}" ${booking.status == st ? 'selected' : ''}>${st.displayName}</option>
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
