<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container">
    <h4 class="section-heading mb-4">Sales <span class="accent">Reports</span></h4>

    <!-- Summary tiles -->
    <div class="row g-3 mb-4">
        <div class="col-6 col-lg-3">
            <div class="stat-tile">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h3 class="fw-bold">&#8377; <fmt:formatNumber value="${totalRevenue}" pattern="#,##,##0"/></h3>
                        <small>Total Revenue</small>
                    </div>
                    <span class="tile-icon"><i class="bi bi-cash-stack"></i></span>
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-3">
            <div class="stat-tile">
                <div class="d-flex justify-content-between align-items-center">
                    <div><h3 class="fw-bold">${totalOrders}</h3><small>Successful Orders</small></div>
                    <span class="tile-icon"><i class="bi bi-bag-check"></i></span>
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-3">
            <div class="stat-tile">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <h3 class="fw-bold">&#8377; <fmt:formatNumber value="${avgOrderValue}" pattern="#,##,##0"/></h3>
                        <small>Avg Order Value</small>
                    </div>
                    <span class="tile-icon"><i class="bi bi-graph-up-arrow"></i></span>
                </div>
            </div>
        </div>
        <div class="col-6 col-lg-3">
            <div class="stat-tile">
                <div class="d-flex justify-content-between align-items-center">
                    <div><h3 class="fw-bold">${fn:length(brandTable)}</h3><small>Brands Sold</small></div>
                    <span class="tile-icon"><i class="bi bi-award"></i></span>
                </div>
            </div>
        </div>
    </div>

    <!-- Charts -->
    <div class="row g-4 mb-4">
        <div class="col-lg-7">
            <div class="chart-box">
                <h6 class="fw-bold mb-3">Revenue by Brand</h6>
                <div class="chart-container" style="position: relative; height: 300px;">
                    <canvas id="brandChart"></canvas>
                </div>
            </div>
        </div>
        <div class="col-lg-5">
            <div class="chart-box">
                <h6 class="fw-bold mb-3">Orders by Status</h6>
                <div class="chart-container" style="position: relative; height: 300px;">
                    <canvas id="statusChart"></canvas>
                </div>
            </div>
        </div>
        <div class="col-12">
            <div class="chart-box">
                <h6 class="fw-bold mb-3">Monthly Revenue (Last 6 Months)</h6>
                <div class="chart-container" style="position: relative; height: 280px;">
                    <canvas id="monthChart"></canvas>
                </div>
            </div>
        </div>
    </div>

    <!-- Top brands table -->
    <div class="card border-0 shadow-sm rounded-4 table-clean">
        <div class="p-3 pb-0"><h6 class="fw-bold mb-0">Brand-wise Revenue Breakdown</h6></div>
        <div class="table-responsive">
            <table class="table align-middle mb-0">
                <thead>
                <tr><th>RANK</th><th>BRAND</th><th>REVENUE</th></tr>
                </thead>
                <tbody>
                <c:forEach items="${brandTable}" var="row" varStatus="i">
                    <tr>
                        <td class="text-muted">${i.count}</td>
                        <td class="fw-semibold">${row[0]}</td>
                        <td>&#8377; <fmt:formatNumber value="${row[1]}" pattern="#,##,##0"/></td>
                    </tr>
                </c:forEach>
                <c:if test="${empty brandTable}">
                    <tr><td colspan="3" class="text-center text-muted py-4">No sales data yet.</td></tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js"></script>
<script>
    const brandData = ${brandJson};
    const statusData = ${statusJson};
    const monthData = ${monthJson};

    Chart.defaults.font.family = "'Segoe UI', system-ui, sans-serif";
    Chart.defaults.animation = false;

    new Chart(document.getElementById('brandChart'), {
        type: 'bar',
        data: {
            labels: brandData.labels,
            datasets: [{
                label: 'Revenue (INR)',
                data: brandData.amounts,
                backgroundColor: 'rgba(230, 57, 70, 0.75)',
                borderRadius: 8
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: { legend: { display: false } },
            scales: { y: { beginAtZero: true } }
        }
    });

    new Chart(document.getElementById('statusChart'), {
        type: 'doughnut',
        data: {
            labels: statusData.labels,
            datasets: [{
                data: statusData.amounts,
                backgroundColor: ['#ffb703', '#457b9d', '#2a9d8f', '#b23a48']
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            animation: false,
            plugins: { legend: { position: 'bottom' } }
        }
    });

    new Chart(document.getElementById('monthChart'), {
        type: 'line',
        data: {
            labels: monthData.labels,
            datasets: [{
                label: 'Revenue (INR)',
                data: monthData.amounts,
                borderColor: '#0b1f3a',
                backgroundColor: 'rgba(11, 31, 58, 0.12)',
                fill: true,
                tension: 0.35,
                pointRadius: 5,
                pointBackgroundColor: '#e63946'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: { legend: { display: false } },
            scales: { y: { beginAtZero: true } }
        }
    });
</script>

<%@ include file="/WEB-INF/jsp/common/footer.jspf" %>
