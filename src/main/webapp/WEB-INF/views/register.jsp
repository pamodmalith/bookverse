<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/views/header.jsp">
    <jsp:param name="pageTitle" value="Register" />
    <jsp:param name="activePage" value="register" />
</jsp:include>

<div class="row justify-content-center py-4">
    <div class="col-md-8 col-lg-6">
        <div class="card border-0 shadow-sm">
            <div class="card-body p-4">
                <h1 class="h4 fw-semibold mb-1">Create a Member Account</h1>
                <p class="text-muted small mb-4">
                    Register to browse the library, reserve books, and track your reading history.
                </p>

                <c:if test="${not empty requestScope.fieldErrors}">
                    <div class="alert alert-danger py-2 small" role="alert">
                        Please fix the highlighted fields below and submit again.
                    </div>
                </c:if>

                <%-- novalidate lets our server-side validation run cleanly and show consistent messages --%>
                <form action="<c:url value='/app/register' />" method="post" novalidate>
                    <div class="mb-3">
                        <label for="fullName" class="form-label">Full Name</label>
                        <input type="text"
                               class="form-control ${not empty requestScope.fieldErrors['fullName'] ? 'is-invalid' : ''}"
                               id="fullName" name="fullName"
                               value="<c:out value='${requestScope.formValues.fullName}' />"
                               placeholder="e.g. Nethmi Jayawardena">
                        <c:if test="${not empty requestScope.fieldErrors['fullName']}">
                            <div class="invalid-feedback">
                                <c:out value="${requestScope.fieldErrors['fullName']}" />
                            </div>
                        </c:if>
                    </div>

                    <div class="mb-3">
                        <label for="email" class="form-label">Email Address</label>
                        <input type="email"
                               class="form-control ${not empty requestScope.fieldErrors['email'] ? 'is-invalid' : ''}"
                               id="email" name="email"
                               value="<c:out value='${requestScope.formValues.email}' />"
                               placeholder="e.g. nethmi@bookverse.edu">
                        <c:if test="${not empty requestScope.fieldErrors['email']}">
                            <div class="invalid-feedback">
                                <c:out value="${requestScope.fieldErrors['email']}" />
                            </div>
                        </c:if>
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-sm-6">
                            <label for="username" class="form-label">Username</label>
                            <input type="text"
                                   class="form-control ${not empty requestScope.fieldErrors['username'] ? 'is-invalid' : ''}"
                                   id="username" name="username"
                                   value="<c:out value='${requestScope.formValues.username}' />"
                                   placeholder="3-20 chars, letters/digits/_">
                            <c:if test="${not empty requestScope.fieldErrors['username']}">
                                <div class="invalid-feedback">
                                    <c:out value="${requestScope.fieldErrors['username']}" />
                                </div>
                            </c:if>
                        </div>

                        <div class="col-sm-6">
                            <label for="phone" class="form-label">Phone Number</label>
                            <input type="text"
                                   class="form-control ${not empty requestScope.fieldErrors['phone'] ? 'is-invalid' : ''}"
                                   id="phone" name="phone"
                                   value="<c:out value='${requestScope.formValues.phone}' />"
                                   placeholder="e.g. 071-555-0142">
                            <c:if test="${not empty requestScope.fieldErrors['phone']}">
                                <div class="invalid-feedback">
                                    <c:out value="${requestScope.fieldErrors['phone']}" />
                                </div>
                            </c:if>
                        </div>
                    </div>

                    <div class="row g-3 mb-4">
                        <div class="col-sm-6">
                            <label for="password" class="form-label">Password</label>
                            <input type="password"
                                   class="form-control ${not empty requestScope.fieldErrors['password'] ? 'is-invalid' : ''}"
                                   id="password" name="password"
                                   placeholder="Minimum 6 characters">
                            <c:if test="${not empty requestScope.fieldErrors['password']}">
                                <div class="invalid-feedback">
                                    <c:out value="${requestScope.fieldErrors['password']}" />
                                </div>
                            </c:if>
                        </div>

                        <div class="col-sm-6">
                            <label for="confirmPassword" class="form-label">Confirm Password</label>
                            <input type="password"
                                   class="form-control ${not empty requestScope.fieldErrors['confirmPassword'] ? 'is-invalid' : ''}"
                                   id="confirmPassword" name="confirmPassword"
                                   placeholder="Re-enter your password">
                            <c:if test="${not empty requestScope.fieldErrors['confirmPassword']}">
                                <div class="invalid-feedback">
                                    <c:out value="${requestScope.fieldErrors['confirmPassword']}" />
                                </div>
                            </c:if>
                        </div>
                    </div>

                    <button type="submit" class="btn btn-primary w-100">Register</button>
                </form>

                <p class="text-center small text-muted mt-3 mb-0">
                    Already have an account?
                    <a href="<c:url value='/app/login' />">Sign in here</a>
                </p>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp" />
