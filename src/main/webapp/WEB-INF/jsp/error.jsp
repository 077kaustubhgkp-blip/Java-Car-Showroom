<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container auth-wrapper">
    <div class="col-md-6 col-lg-5 text-center">
        <div class="card auth-card">
            <div class="card-body p-5">
                <i class="bi bi-exclamation-triangle display-3 text-warning"></i>
                <h4 class="fw-bold mt-3 mb-2">Oops!</h4>
                <p class="text-muted">${empty message ? 'Something went wrong.' : message}</p>
                <div class="d-flex justify-content-center gap-2 mt-4">
                    <a href="${ctx}/" class="btn btn-outline-dark"><i class="bi bi-house me-1"></i>Home</a>
                    <a href="${ctx}/cars" class="btn btn-danger"><i class="bi bi-car-front me-1"></i>Browse Cars</a>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jspf" %>
