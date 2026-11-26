<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<!-- Hero -->
<section class="hero text-center">
    <div class="container py-5">
        <div class="row justify-content-center py-lg-4">
            <div class="col-lg-8">
                <h1 class="display-5 fw-bold mb-3">Find Your Perfect Drive</h1>
                <p class="lead mb-4">Premium cars, transparent prices and a showroom experience that comes to
                    your screen. Browse, book a test drive and buy online.</p>
                <form action="${ctx}/cars" method="get" class="row g-2 justify-content-center">
                    <div class="col-md-4">
                        <input type="text" class="form-control form-control-lg" name="q"
                               placeholder="Search brand or model...">
                    </div>
                    <div class="col-md-3">
                        <select class="form-select form-select-lg" name="brand">
                            <option value="">Any Brand</option>
                            <c:forEach items="${brands}" var="b">
                                <option value="${b}">${b}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-auto">
                        <button type="submit" class="btn btn-danger btn-lg px-4">
                            <i class="bi bi-search me-1"></i>Search
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</section>

<!-- Stats -->
<div class="container mt-4">
    <div class="row g-3">
        <div class="col-6 col-lg-3">
            <div class="stat-tile">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h3 class="fw-bold">${stats.availableCars}</h3>
                        <small>Cars Available</small>
                    </div>
                    <span class="tile-icon"><i class="bi bi-car-front"></i></span>
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-3">
            <div class="stat-tile">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h3 class="fw-bold">${stats.soldCars}</h3>
                        <small>Cars Delivered</small>
                    </div>
                    <span class="tile-icon"><i class="bi bi-check2-circle"></i></span>
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-3">
            <div class="stat-tile">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h3 class="fw-bold">${stats.brands}</h3>
                        <small>Brands in Store</small>
                    </div>
                    <span class="tile-icon"><i class="bi bi-award"></i></span>
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-3">
            <div class="stat-tile">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h3 class="fw-bold">${stats.customers}</h3>
                        <small>Happy Customers</small>
                    </div>
                    <span class="tile-icon"><i class="bi bi-people"></i></span>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Featured cars -->
<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-end mb-3">
        <h4 class="section-heading mb-0">Featured <span class="accent">Cars</span></h4>
        <a href="${ctx}/cars" class="btn btn-sm btn-outline-dark">View All <i class="bi bi-arrow-right ms-1"></i></a>
    </div>
    <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
        <c:forEach items="${featuredCars}" var="car">
            <%@ include file="/WEB-INF/jsp/common/car-card.jspf" %>
        </c:forEach>
    </div>
</div>

<!-- Why choose us -->
<div class="container mt-5 mb-4">
    <h4 class="section-heading text-center mb-4">Why Choose <span class="accent">PrimeMotors?</span></h4>
    <div class="row g-4">
        <div class="col-md-4">
            <div class="text-center p-4 bg-white rounded-4 shadow-sm h-100">
                <span class="feature-icon mb-3"><i class="bi bi-patch-check"></i></span>
                <h6 class="fw-bold">Certified Quality</h6>
                <p class="small text-muted mb-0">Every car passes a 150-point inspection before it is listed
                    in our showroom.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="text-center p-4 bg-white rounded-4 shadow-sm h-100">
                <span class="feature-icon mb-3"><i class="bi bi-currency-rupee"></i></span>
                <h6 class="fw-bold">Transparent Pricing</h6>
                <p class="small text-muted mb-0">No hidden charges - the price you see is the price you pay,
                    always.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="text-center p-4 bg-white rounded-4 shadow-sm h-100">
                <span class="feature-icon mb-3"><i class="bi bi-calendar2-check"></i></span>
                <h6 class="fw-bold">Easy Test Drives</h6>
                <p class="small text-muted mb-0">Book a test drive slot online and our team will arrange
                    everything for you.</p>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jspf" %>
