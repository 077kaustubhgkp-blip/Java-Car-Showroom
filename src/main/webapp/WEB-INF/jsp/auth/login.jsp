<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container auth-wrapper">
    <div class="col-md-5 col-lg-4">
        <div class="card auth-card">
            <div class="card-body p-4">
                <h3 class="text-center fw-bold mb-1">Welcome Back</h3>
                <p class="text-center text-muted small mb-4">Login to your PrimeMotors account</p>

                <c:if test="${not empty param.msg}">
                    <div class="alert alert-info py-2 small"><i class="bi bi-info-circle me-1"></i>${param.msg}</div>
                </c:if>
                <c:if test="${not empty flashError}">
                    <div class="alert alert-danger py-2 small"><i class="bi bi-x-circle me-1"></i>${flashError}</div>
                </c:if>
                <c:if test="${not empty flashSuccess}">
                    <div class="alert alert-success py-2 small"><i class="bi bi-check-circle me-1"></i>${flashSuccess}</div>
                </c:if>

                <form method="post" action="${ctx}/login">
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Email address</label>
                        <input type="email" class="form-control" name="email" placeholder="you@example.com" required>
                    </div>
                    <div class="mb-4">
                        <label class="form-label small fw-semibold">Password</label>
                        <input type="password" class="form-control" name="password" placeholder="Your password" required>
                    </div>
                    <button type="submit" class="btn btn-danger w-100 py-2 fw-semibold">Login</button>
                </form>

                <p class="text-center small mt-3 mb-0">New here?
                    <a href="${ctx}/register" class="fw-semibold text-danger">Create an account</a></p>

                <div class="demo-box mt-4">
                    <strong class="small"><i class="bi bi-key me-1"></i>Demo Credentials</strong>
                    <div class="small">Admin: admin@primemotors.com / admin123</div>
                    <div class="small">Customer: rahul@example.com / customer123</div>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jspf" %>
