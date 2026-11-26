<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<%@ include file="/WEB-INF/jsp/common/head.jspf" %>

<div class="container auth-wrapper">
    <div class="col-md-6 col-lg-5">
        <div class="card auth-card">
            <div class="card-body p-4">
                <h3 class="text-center fw-bold mb-1">Create Account</h3>
                <p class="text-center text-muted small mb-4">Join PrimeMotors and start your car journey</p>

                <form:form modelAttribute="user" action="${ctx}/register" method="post">
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Full Name</label>
                        <form:input path="fullName" cssClass="form-control" placeholder="e.g. Aarav Gupta"/>
                        <form:errors path="fullName" cssClass="field-error"/>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Email address</label>
                        <form:input path="email" cssClass="form-control" placeholder="you@example.com"/>
                        <form:errors path="email" cssClass="field-error"/>
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Mobile Number</label>
                        <form:input path="phone" cssClass="form-control" placeholder="10-digit mobile number"/>
                        <form:errors path="phone" cssClass="field-error"/>
                    </div>
                    <div class="row">
                        <div class="col-sm-6 mb-3">
                            <label class="form-label small fw-semibold">Password</label>
                            <form:password path="password" cssClass="form-control" placeholder="Min 6 characters"/>
                            <form:errors path="password" cssClass="field-error"/>
                        </div>
                        <div class="col-sm-6 mb-3">
                            <label class="form-label small fw-semibold">Confirm Password</label>
                            <input type="password" class="form-control" name="confirmPassword"
                                   placeholder="Repeat password">
                        </div>
                    </div>
                    <button type="submit" class="btn btn-danger w-100 py-2 fw-semibold">Create Account</button>
                </form:form>

                <p class="text-center small mt-3 mb-0">Already registered?
                    <a href="${ctx}/login" class="fw-semibold text-danger">Login here</a></p>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jsp/common/footer.jspf" %>
