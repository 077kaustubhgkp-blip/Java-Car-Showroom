<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container">
    <h4 class="section-heading mb-4">Book a Test Drive <span class="accent">- ${car.brand} ${car.model}</span></h4>

    <div class="row g-4">
        <div class="col-lg-5">
            <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
                <img src="${car.imageUrl}" class="car-img" alt="${car.brand} ${car.model}"
                     onerror="this.src='${ctx}/images/cars/placeholder.svg'">
                <div class="card-body">
                    <h5 class="fw-bold text-navy mb-2">${car.brand} ${car.model}</h5>
                    <p class="small text-muted mb-0">
                        ${car.year} &bull; ${car.fuelType.displayName} &bull; ${car.transmission.displayName}
                    </p>
                    <div class="d-flex justify-content-between border-top pt-3 mt-3">
                        <span class="fw-semibold">Price</span>
                        <span class="price">&#8377; <fmt:formatNumber value="${car.price}" pattern="#,##,##0"/></span>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-lg-7">
            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-body p-4">
                    <h6 class="fw-bold mb-3"><i class="bi bi-calendar2-check me-2 text-danger"></i>Choose Your Slot</h6>
                    <form:form modelAttribute="testDrive" action="${ctx}/test-drive/${car.id}" method="post">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label small fw-semibold">Your Name</label>
                                <form:input path="name" cssClass="form-control" placeholder="Full name"/>
                                <form:errors path="name" cssClass="field-error"/>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label small fw-semibold">Mobile Number</label>
                                <form:input path="phone" cssClass="form-control" placeholder="10-digit mobile"/>
                                <form:errors path="phone" cssClass="field-error"/>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label small fw-semibold">Preferred Date</label>
                                <form:input path="preferredDate" type="date" cssClass="form-control" min="${today}"/>
                                <form:errors path="preferredDate" cssClass="field-error"/>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label small fw-semibold">Time Slot</label>
                                <form:select path="timeSlot" cssClass="form-select">
                                    <form:option value="" label="Select a slot"/>
                                    <form:options items="${timeSlots}"/>
                                </form:select>
                                <form:errors path="timeSlot" cssClass="field-error"/>
                            </div>
                        </div>
                        <div class="alert alert-light border small mb-3">
                            <i class="bi bi-info-circle text-danger me-1"></i>
                            Our showroom executive will confirm your slot on call. Please carry a valid driving
                            licence for the test drive.
                        </div>
                        <div class="d-flex justify-content-between">
                            <a href="${ctx}/cars/${car.id}" class="btn btn-outline-secondary">Back</a>
                            <button type="submit" class="btn btn-danger px-4 fw-semibold">Book Test Drive</button>
                        </div>
                    </form:form>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jspf" %>
