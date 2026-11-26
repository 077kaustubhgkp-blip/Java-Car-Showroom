<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container">
    <h4 class="section-heading mb-4">Admin <span class="accent">Dashboard</span></h4>

    <!-- Stat cards -->
    <div class="row g-3 mb-4">
        <div class="col-6 col-lg-4">
            <div class="stat-tile">
                <div class="d-flex justify-content-between align-items-center">
                    <div><h3 class="fw-bold">${stats.availableCars}</h3><small>Cars Available</small></div>
                    <span class="tile-icon"><i class="bi bi-car-front"></i></span>
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-4">
            <div class="stat-tile">
                <div class="d-flex justify-content-between align-items-center">
                    <div><h3 class="fw-bold">${stats.soldCars}</h3><small>Cars Sold</small></div>
                    <span class="tile-icon"><i class="bi bi-check2-circle"></i></span>
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-4">
            <div class="stat-tile">
                <div class="d-flex justify-content-between align-items-center">
                    <div><h3 class="fw-bold">${stats.pendingOrders}</h3><small>Pending Orders</small></div>
                    <span class="tile-icon"><i class="bi bi-hourglass-split"></i></span>
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-4">
            <div class="stat-tile">
                <div class="d-flex justify-content-between align-items-center">
                    <div><h3 class="fw-bold">${stats.pendingTestDrives}</h3><small>Test Drives to Confirm</small></div>
                    <span class="tile-icon"><i class="bi bi-calendar2-check"></i></span>
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-4">
            <div class="stat-tile">
                <div class="d-flex justify-content-between align-items-center">
                    <div><h3 class="fw-bold">${stats.customers}</h3><small>Registered Customers</small></div>
                    <span class="tile-icon"><i class="bi bi-people"></i></span>
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-4">
            <div class="stat-tile">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h3 class="fw-bold">&#8377; <fmt:formatNumber value="${stats.totalRevenue}" pattern="#,##,##0"/></h3>
                        <small>Total Revenue (Confirmed + Delivered)</small>
                    </div>
                    <span class="tile-icon"><i class="bi bi-cash-stack"></i></span>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick actions -->
    <div class="d-flex flex-wrap gap-2 mb-4">
        <a href="${ctx}/admin/cars/add" class="btn btn-danger"><i class="bi bi-plus-lg me-1"></i>Add New Car</a>
        <a href="${ctx}/admin/orders" class="btn btn-outline-dark"><i class="bi bi-bag me-1"></i>Manage Orders</a>
        <a href="${ctx}/admin/test-drives" class="btn btn-outline-dark"><i class="bi bi-calendar2-week me-1"></i>Test Drives</a>
        <a href="${ctx}/admin/reports" class="btn btn-outline-dark"><i class="bi bi-graph-up me-1"></i>View Reports</a>
    </div>

    <div class="row g-4">
        <!-- Recent orders -->
        <div class="col-lg-7">
            <div class="card border-0 shadow-sm rounded-4 table-clean">
                <div class="d-flex justify-content-between align-items-center p-3 pb-0">
                    <h6 class="fw-bold mb-0">Recent Orders</h6>
                    <a href="${ctx}/admin/orders" class="small">View all</a>
                </div>
                <div class="table-responsive">
                    <table class="table align-middle mb-0">
                        <thead>
                        <tr><th>ORDER</th><th>CAR</th><th>CUSTOMER</th><th>AMOUNT</th><th>STATUS</th></tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${recentOrders}" var="order">
                            <tr>
                                <td class="fw-semibold">#${order.id}</td>
                                <td class="small">${order.car.brand} ${order.car.model}</td>
                                <td class="small">${order.customerName}</td>
                                <td class="small fw-semibold">&#8377; <fmt:formatNumber value="${order.totalAmount}" pattern="#,##,##0"/></td>
                                <td><span class="badge badge-status badge-${fn:toLowerCase(order.status)}">${order.status.displayName}</span></td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Recent test drives -->
        <div class="col-lg-5">
            <div class="card border-0 shadow-sm rounded-4 table-clean">
                <div class="d-flex justify-content-between align-items-center p-3 pb-0">
                    <h6 class="fw-bold mb-0">Recent Test Drive Requests</h6>
                    <a href="${ctx}/admin/test-drives" class="small">View all</a>
                </div>
                <div class="table-responsive">
                    <table class="table align-middle mb-0">
                        <thead>
                        <tr><th>CAR</th><th>CUSTOMER</th><th>DATE</th><th>STATUS</th></tr>
                        </thead>
                        <tbody>
                        <c:forEach items="${recentTestDrives}" var="td">
                            <tr>
                                <td class="small">${td.car.brand} ${td.car.model}</td>
                                <td class="small">${td.name}</td>
                                <td class="small">${td.preferredDateFormatted}</td>
                                <td><span class="badge badge-status badge-${fn:toLowerCase(td.status)}">${td.status.displayName}</span></td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jspf" %>
