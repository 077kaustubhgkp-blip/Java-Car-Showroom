<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container">
    <h4 class="section-heading mb-3">My Test <span class="accent">Drives</span></h4>

    <c:choose>
        <c:when test="${empty bookings}">
            <div class="text-center py-5 bg-white rounded-4 shadow-sm">
                <i class="bi bi-calendar-x display-4 text-secondary"></i>
                <h5 class="mt-3 fw-bold">No test drives booked</h5>
                <p class="text-muted small">Experience a car before you buy it - book a free test drive today.</p>
                <a href="${ctx}/cars" class="btn btn-danger">Browse Cars</a>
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
                            <th>DATE</th>
                            <th>TIME SLOT</th>
                            <th>STATUS</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${bookings}" var="booking">
                            <tr>
                                <td class="fw-semibold">#${booking.id}</td>
                                <td>
                                    <a href="${ctx}/cars/${booking.car.id}" class="text-decoration-none fw-semibold text-navy">
                                        ${booking.car.brand} ${booking.car.model}</a>
                                    <div class="small text-muted">${booking.car.year} &bull; ${booking.car.color}</div>
                                </td>
                                <td class="small">${booking.preferredDateFormatted}</td>
                                <td class="small">${booking.timeSlot}</td>
                                <td>
                                    <span class="badge badge-status badge-${fn:toLowerCase(booking.status)}">${booking.status.displayName}</span>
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
