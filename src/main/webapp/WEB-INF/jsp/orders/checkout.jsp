<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container">
    <h4 class="section-heading mb-4">Checkout <span class="accent">- ${car.brand} ${car.model}</span></h4>

    <div class="row g-4">
        <!-- Car summary -->
        <div class="col-lg-5">
            <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
                <img src="${car.imageUrl}" class="car-img" alt="${car.brand} ${car.model}"
                     onerror="this.src='${ctx}/images/cars/placeholder.svg'">
                <div class="card-body">
                    <h5 class="fw-bold text-navy mb-2">${car.brand} ${car.model} <span
                            class="badge badge-status badge-available ms-1">${car.status.displayName}</span></h5>
                    <p class="small text-muted mb-2">
                        ${car.year} &bull; ${car.fuelType.displayName} &bull; ${car.transmission.displayName}
                        &bull; ${car.color}
                    </p>
                    <div class="d-flex justify-content-between border-top pt-3">
                        <span class="fw-semibold">On-road Price</span>
                        <span class="price fs-5">&#8377; <fmt:formatNumber value="${car.price}" pattern="#,##,##0"/></span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Order form -->
        <div class="col-lg-7">
            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-body p-4">
                    <h6 class="fw-bold mb-3"><i class="bi bi-truck me-2 text-danger"></i>Delivery &amp; Payment Details</h6>
                    <form:form modelAttribute="checkoutForm" action="${ctx}/buy/${car.id}" method="post">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label small fw-semibold">Your Name</label>
                                <form:input path="customerName" cssClass="form-control" placeholder="Full name"/>
                                <form:errors path="customerName" cssClass="field-error"/>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label small fw-semibold">Mobile Number</label>
                                <form:input path="customerPhone" cssClass="form-control" placeholder="10-digit mobile"/>
                                <form:errors path="customerPhone" cssClass="field-error"/>
                            </div>
                            <div class="col-12 mb-3">
                                <label class="form-label small fw-semibold">Delivery Address</label>
                                <form:textarea path="address" cssClass="form-control" rows="3"
                                               placeholder="House no, street, city, state, pin code"/>
                                <form:errors path="address" cssClass="field-error"/>
                            </div>
                            <div class="col-12 mb-3">
                                <label class="form-label small fw-semibold d-block">Payment Method</label>
                                <div class="row g-2">
                                    <div class="col-sm-4">
                                        <label class="pay-option w-100">
                                            <form:radiobutton path="paymentMethod" value="UPI"/> <i class="bi bi-phone me-1"></i>UPI
                                        </label>
                                    </div>
                                    <div class="col-sm-4">
                                        <label class="pay-option w-100">
                                            <form:radiobutton path="paymentMethod" value="CARD"/> <i class="bi bi-credit-card me-1"></i>Card
                                        </label>
                                    </div>
                                    <div class="col-sm-4">
                                        <label class="pay-option w-100">
                                            <form:radiobutton path="paymentMethod" value="CASH"/> <i class="bi bi-cash me-1"></i>Cash
                                        </label>
                                    </div>
                                </div>
                                <form:errors path="paymentMethod" cssClass="field-error"/>
                            </div>
                        </div>
                        <div class="alert alert-light border small mb-3">
                            <i class="bi bi-info-circle text-danger me-1"></i>
                            Your order will be created with status <strong>Pending</strong>. Our showroom team
                            will call you within 24 hours to complete documentation and payment.
                        </div>
                        <div class="d-flex justify-content-between align-items-center">
                            <a href="${ctx}/cars/${car.id}" class="btn btn-outline-secondary">Back</a>
                            <button type="submit" class="btn btn-danger px-4 fw-semibold">
                                Place Order &mdash; &#8377; <fmt:formatNumber value="${car.price}" pattern="#,##,##0"/>
                            </button>
                        </div>
                    </form:form>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jspf" %>
