<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h4 class="section-heading mb-0">Manage <span class="accent">Cars</span></h4>
        <a href="${ctx}/admin/cars/add" class="btn btn-danger"><i class="bi bi-plus-lg me-1"></i>Add New Car</a>
    </div>

    <!-- Search -->
    <form method="get" action="${ctx}/admin/cars" class="row g-2 mb-4">
        <div class="col-md-4">
            <input type="text" class="form-control" name="q" value="${q}" placeholder="Search by brand or model...">
        </div>
        <div class="col-auto">
            <button class="btn btn-dark" type="submit"><i class="bi bi-search me-1"></i>Search</button>
        </div>
        <div class="col-auto">
            <a href="${ctx}/admin/cars" class="btn btn-outline-secondary">Reset</a>
        </div>
    </form>

    <div class="card border-0 shadow-sm rounded-4 table-clean">
        <div class="table-responsive">
            <table class="table align-middle mb-0">
                <thead>
                <tr>
                    <th>CAR</th>
                    <th>YEAR</th>
                    <th>FUEL</th>
                    <th>TRANSMISSION</th>
                    <th>PRICE</th>
                    <th>STATUS</th>
                    <th class="text-end">ACTIONS</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${cars}" var="car">
                    <tr>
                        <td>
                            <div class="d-flex align-items-center gap-2">
                                <img src="${car.imageUrl}" class="car-thumb" alt="${car.brand}"
                                     onerror="this.src='${ctx}/images/cars/placeholder.svg'">
                                <div>
                                    <div class="fw-semibold">${car.brand} ${car.model}</div>
                                    <div class="small text-muted">${car.color}</div>
                                </div>
                            </div>
                        </td>
                        <td class="small">${car.year}</td>
                        <td class="small">${car.fuelType.displayName}</td>
                        <td class="small">${car.transmission.displayName}</td>
                        <td class="fw-semibold">&#8377; <fmt:formatNumber value="${car.price}" pattern="#,##,##0"/></td>
                        <td><span class="badge badge-status ${car.status == 'AVAILABLE' ? 'badge-available' : 'badge-sold'}">${car.status.displayName}</span></td>
                        <td class="text-end">
                            <div class="d-inline-flex gap-1">
                                <a href="${ctx}/admin/cars/edit/${car.id}" class="btn btn-sm btn-outline-primary" title="Edit">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <form method="post" action="${ctx}/admin/cars/${car.id}/toggle-status" class="d-inline"
                                      onsubmit="return confirm('Change status of ${car.brand} ${car.model}?')">
                                    <button type="submit" class="btn btn-sm btn-outline-warning" title="Toggle Available / Sold">
                                        <i class="bi bi-arrow-repeat"></i>
                                    </button>
                                </form>
                                <form method="post" action="${ctx}/admin/cars/delete/${car.id}" class="d-inline"
                                      onsubmit="return confirm('Delete ${car.brand} ${car.model} permanently?')">
                                    <button type="submit" class="btn btn-sm btn-outline-danger" title="Delete">
                                        <i class="bi bi-trash"></i>
                                    </button>
                                </form>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty cars}">
                    <tr><td colspan="7" class="text-center text-muted py-4">No cars found.</td></tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jspf" %>
