<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container">
    <h4 class="section-heading mb-3">Browse <span class="accent">Our Cars</span></h4>

    <!-- Filter bar -->
    <div class="card border-0 shadow-sm rounded-4 mb-4">
        <div class="card-body p-3">
            <form method="get" action="${ctx}/cars" class="row g-2 align-items-end">
                <div class="col-6 col-lg-2">
                    <label class="form-label small text-muted mb-1">Search</label>
                    <input type="text" class="form-control" name="q" value="${selected.q}" placeholder="Brand / model">
                </div>
                <div class="col-6 col-lg-2">
                    <label class="form-label small text-muted mb-1">Brand</label>
                    <select class="form-select" name="brand">
                        <option value="">All Brands</option>
                        <c:forEach items="${brands}" var="b">
                            <option value="${b}" ${selected.brand == b ? 'selected' : ''}>${b}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-6 col-lg-2">
                    <label class="form-label small text-muted mb-1">Fuel</label>
                    <select class="form-select" name="fuel">
                        <option value="">Any</option>
                        <c:forEach items="${fuelTypes}" var="f">
                            <option value="${f}" ${selected.fuel == f ? 'selected' : ''}>${f.displayName}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-6 col-lg-2">
                    <label class="form-label small text-muted mb-1">Transmission</label>
                    <select class="form-select" name="transmission">
                        <option value="">Any</option>
                        <c:forEach items="${transmissions}" var="t">
                            <option value="${t}" ${selected.transmission == t ? 'selected' : ''}>${t.displayName}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-6 col-lg-2">
                    <label class="form-label small text-muted mb-1">Condition</label>
                    <select class="form-select" name="status">
                        <option value="">All</option>
                        <option value="AVAILABLE" ${selected.status == 'AVAILABLE' ? 'selected' : ''}>Available</option>
                        <option value="SOLD" ${selected.status == 'SOLD' ? 'selected' : ''}>Sold</option>
                    </select>
                </div>
                <div class="col-6 col-lg-1">
                    <label class="form-label small text-muted mb-1">Max &#8377;</label>
                    <input type="number" class="form-control" name="maxPrice" value="${selected.maxPrice}" placeholder="Budget">
                </div>
                <div class="col-6 col-lg-1 d-grid">
                    <button type="submit" class="btn btn-danger"><i class="bi bi-search"></i></button>
                </div>
            </form>
        </div>
    </div>

    <!-- Results -->
    <c:choose>
        <c:when test="${cars.totalElements == 0}">
            <div class="text-center py-5 bg-white rounded-4 shadow-sm">
                <i class="bi bi-search display-4 text-secondary"></i>
                <h5 class="mt-3 fw-bold">No cars match your filters</h5>
                <p class="text-muted small">Try changing the search text or clearing the filters.</p>
                <a href="${ctx}/cars" class="btn btn-outline-danger btn-sm">Clear Filters</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="d-flex justify-content-between align-items-center mb-3">
                <small class="text-muted">${cars.totalElements} car(s) found</small>
                <form method="get" action="${ctx}/cars" class="d-flex align-items-center gap-2">
                    <input type="hidden" name="brand" value="${selected.brand}">
                    <input type="hidden" name="fuel" value="${selected.fuel}">
                    <input type="hidden" name="transmission" value="${selected.transmission}">
                    <input type="hidden" name="maxPrice" value="${selected.maxPrice}">
                    <input type="hidden" name="q" value="${selected.q}">
                    <input type="hidden" name="status" value="${selected.status}">
                    <input type="hidden" name="page" value="0">
                    <label class="small text-muted">Sort by</label>
                    <select class="form-select form-select-sm" name="sort" onchange="this.form.submit()">
                        <option value="newest" ${selected.sort == 'newest' ? 'selected' : ''}>Newest First</option>
                        <option value="price-asc" ${selected.sort == 'price-asc' ? 'selected' : ''}>Price: Low to High</option>
                        <option value="price-desc" ${selected.sort == 'price-desc' ? 'selected' : ''}>Price: High to Low</option>
                    </select>
                </form>
            </div>

            <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
                <c:forEach items="${cars.content}" var="car">
                    <%@ include file="/WEB-INF/jsp/common/car-card.jspf" %>
                </c:forEach>
            </div>

            <!-- Pagination -->
            <c:if test="${cars.totalPages > 1}">
                <nav class="mt-4">
                    <ul class="pagination justify-content-center">
                        <li class="page-item ${cars.first ? 'disabled' : ''}">
                            <a class="page-link" href="${ctx}/cars?${paramString}&page=${cars.number - 1}">Previous</a>
                        </li>
                        <c:forEach begin="0" end="${cars.totalPages - 1}" var="p">
                            <li class="page-item ${cars.number == p ? 'active' : ''}">
                                <a class="page-link" href="${ctx}/cars?${paramString}&page=${p}">${p + 1}</a>
                            </li>
                        </c:forEach>
                        <li class="page-item ${cars.last ? 'disabled' : ''}">
                            <a class="page-link" href="${ctx}/cars?${paramString}&page=${cars.number + 1}">Next</a>
                        </li>
                    </ul>
                </nav>
            </c:if>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jspf" %>
