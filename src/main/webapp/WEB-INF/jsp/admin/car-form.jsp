<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container">
    <h4 class="section-heading mb-4">
        <c:choose>
            <c:when test="${car.id == null}">Add <span class="accent">New Car</span></c:when>
            <c:otherwise>Edit <span class="accent">${car.brand} ${car.model}</span></c:otherwise>
        </c:choose>
    </h4>

    <div class="card border-0 shadow-sm rounded-4">
        <div class="card-body p-4">
            <c:set var="formAction" value="${car.id == null ? '/admin/cars/add' : '/admin/cars/edit/'.concat(car.id)}"/>
            <form:form modelAttribute="car" action="${ctx}${formAction}" method="post">
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label small fw-semibold">Brand</label>
                        <form:input path="brand" cssClass="form-control" placeholder="e.g. Hyundai"/>
                        <form:errors path="brand" cssClass="field-error"/>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label small fw-semibold">Model</label>
                        <form:input path="model" cssClass="form-control" placeholder="e.g. Creta"/>
                        <form:errors path="model" cssClass="field-error"/>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label small fw-semibold">Manufacturing Year</label>
                        <form:input path="year" type="number" cssClass="form-control" placeholder="e.g. 2024"/>
                        <form:errors path="year" cssClass="field-error"/>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label small fw-semibold">Price (&#8377;)</label>
                        <form:input path="price" type="number" step="1000" cssClass="form-control" placeholder="e.g. 1550000"/>
                        <form:errors path="price" cssClass="field-error"/>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label small fw-semibold">Colour</label>
                        <form:input path="color" cssClass="form-control" placeholder="e.g. Titan Grey"/>
                        <form:errors path="color" cssClass="field-error"/>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label small fw-semibold">Fuel Type</label>
                        <form:select path="fuelType" cssClass="form-select">
                            <form:option value="" label="Select fuel type"/>
                            <form:options items="${fuelTypes}"/>
                        </form:select>
                        <form:errors path="fuelType" cssClass="field-error"/>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label small fw-semibold">Transmission</label>
                        <form:select path="transmission" cssClass="form-select">
                            <form:option value="" label="Select transmission"/>
                            <form:options items="${transmissions}"/>
                        </form:select>
                        <form:errors path="transmission" cssClass="field-error"/>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label small fw-semibold">Status</label>
                        <form:select path="status" cssClass="form-select">
                            <form:options items="${statuses}"/>
                        </form:select>
                        <form:errors path="status" cssClass="field-error"/>
                    </div>
                    <div class="col-md-8 mb-3">
                        <label class="form-label small fw-semibold">Car Image</label>
                        <form:select path="imageUrl" cssClass="form-select" id="imageUrl" onchange="updatePreview()">
                            <form:options items="${carImages}"/>
                        </form:select>
                        <form:errors path="imageUrl" cssClass="field-error"/>
                        <div class="mt-2">
                            <img id="imgPreview" src="" alt="Preview"
                                 style="max-width: 260px; max-height: 150px; object-fit: cover; border-radius: 10px;">
                        </div>
                    </div>
                    <div class="col-md-12 mb-3">
                        <label class="form-label small fw-semibold">Description</label>
                        <form:textarea path="description" cssClass="form-control" rows="3"
                                       placeholder="Short description shown on the car detail page"/>
                        <form:errors path="description" cssClass="field-error"/>
                    </div>
                </div>
                <div class="d-flex justify-content-between">
                    <a href="${ctx}/admin/cars" class="btn btn-outline-secondary">Cancel</a>
                    <button type="submit" class="btn btn-danger px-4 fw-semibold">
                        ${car.id == null ? 'Add Car' : 'Save Changes'}
                    </button>
                </div>
            </form:form>
        </div>
    </div>
</div>

<script>
    const imgSelect = document.getElementById('imageUrl');
    const preview = document.getElementById('imgPreview');
    function updatePreview() {
        if (imgSelect && imgSelect.value) {
            preview.src = imgSelect.value;
        }
    }
    updatePreview();
</script>

<%@ include file="/WEB-INF/jsp/common/footer.jspf" %>
