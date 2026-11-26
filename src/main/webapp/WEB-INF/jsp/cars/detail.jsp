<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb small">
            <li class="breadcrumb-item"><a href="${ctx}/" class="text-decoration-none">Home</a></li>
            <li class="breadcrumb-item"><a href="${ctx}/cars" class="text-decoration-none">Cars</a></li>
            <li class="breadcrumb-item active">${car.brand} ${car.model}</li>
        </ol>
    </nav>

    <div class="row g-4">
        <!-- Image -->
        <div class="col-lg-6">
            <div class="bg-white rounded-4 shadow-sm p-3">
                <img src="${car.imageUrl}" class="img-fluid rounded-3 w-100"
                     style="max-height: 430px; object-fit: cover;"
                     alt="${car.brand} ${car.model}"
                     onerror="this.src='${ctx}/images/cars/placeholder.svg'">
            </div>
        </div>

        <!-- Info -->
        <div class="col-lg-6">
            <div class="bg-white rounded-4 shadow-sm p-4 h-100">
                <div class="d-flex justify-content-between align-items-start mb-2">
                    <h3 class="fw-bold mb-0 text-navy">${car.brand} ${car.model}</h3>
                    <span class="badge badge-status ${car.status == 'AVAILABLE' ? 'badge-available' : 'badge-sold'}">
                        ${car.status.displayName}</span>
                </div>
                <p class="price fs-4 mb-3">&#8377; <fmt:formatNumber value="${car.price}" pattern="#,##,##0"/></p>

                <table class="table table-sm small">
                    <tbody>
                    <tr><td class="text-muted"><i class="bi bi-building me-2"></i>Brand</td><td class="fw-semibold">${car.brand}</td></tr>
                    <tr><td class="text-muted"><i class="bi bi-car-front me-2"></i>Model</td><td class="fw-semibold">${car.model}</td></tr>
                    <tr><td class="text-muted"><i class="bi bi-calendar3 me-2"></i>Manufacturing Year</td><td class="fw-semibold">${car.year}</td></tr>
                    <tr><td class="text-muted"><i class="bi bi-fuel-pump me-2"></i>Fuel Type</td><td class="fw-semibold">${car.fuelType.displayName}</td></tr>
                    <tr><td class="text-muted"><i class="bi bi-gear me-2"></i>Transmission</td><td class="fw-semibold">${car.transmission.displayName}</td></tr>
                    <tr><td class="text-muted"><i class="bi bi-palette me-2"></i>Colour</td><td class="fw-semibold">${car.color}</td></tr>
                    <tr><td class="text-muted"><i class="bi bi-clock-history me-2"></i>Listed On</td><td class="fw-semibold">${car.listedOnFormatted}</td></tr>
                    </tbody>
                </table>

                <p class="text-muted small border-top pt-3">${car.description}</p>

                <div class="d-grid gap-2 mt-3">
                    <c:choose>
                        <c:when test="${car.status == 'SOLD'}">
                            <button class="btn btn-secondary btn-lg" disabled>
                                <i class="bi bi-x-circle me-2"></i>SOLD OUT
                            </button>
                        </c:when>
                        <c:when test="${sessionScope.userRole == 'ADMIN'}">
                            <a href="${ctx}/admin/cars/edit/${car.id}" class="btn btn-outline-dark btn-lg">
                                <i class="bi bi-pencil-square me-2"></i>Edit This Car (Admin)
                            </a>
                        </c:when>
                        <c:otherwise>
                            <a href="${ctx}/buy/${car.id}" class="btn btn-danger btn-lg fw-semibold">
                                <i class="bi bi-lightning-charge-fill me-2"></i>Buy Now
                            </a>
                            <a href="${ctx}/test-drive/${car.id}" class="btn btn-outline-dark btn-lg">
                                <i class="bi bi-calendar2-check me-2"></i>Book a Test Drive
                            </a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <!-- Related cars -->
    <c:if test="${not empty relatedCars}">
        <h5 class="section-heading mt-5 mb-3">You May Also <span class="accent">Like</span></h5>
        <div class="row row-cols-1 row-cols-md-2 row-cols-lg-4 g-4">
            <c:forEach items="${relatedCars}" var="car">
                <%@ include file="/WEB-INF/jsp/common/car-card.jspf" %>
            </c:forEach>
        </div>
    </c:if>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jspf" %>
