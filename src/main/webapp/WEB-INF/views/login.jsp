<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/views/header.jsp">
    <jsp:param name="pageTitle" value="Login" />
    <jsp:param name="activePage" value="login" />
</jsp:include>

<%-- Pre-fill username from failed attempt first, otherwise from the remember-me cookie --%>
<c:set var="prefilledUsername"
       value="${not empty requestScope.enteredUsername ? requestScope.enteredUsername : cookie.bookverseRememberUser.value}" />

<div class="row justify-content-center py-4">
    <div class="col-md-7 col-lg-5">
        <div class="card border-0 shadow-sm">
            <div class="card-body p-4">
                <h1 class="h4 fw-semibold mb-1">Sign in to BookVerse</h1>
                <p class="text-muted small mb-4">
                    Access the campus catalogue, reservations, and announcements.
                </p>

                <c:if test="${param.authRequired == '1'}">
                    <div class="alert alert-warning py-2 small" role="alert">
                        Please sign in to open that page.
                    </div>
                </c:if>

                <c:if test="${param.loggedOut == '1'}">
                    <div class="alert alert-success py-2 small" role="alert">
                        You have been signed out safely.
                    </div>
                </c:if>

                <c:if test="${not empty requestScope.errorMessage}">
                    <div class="alert alert-danger py-2 small" role="alert">
                        <c:out value="${requestScope.errorMessage}" />
                    </div>
                </c:if>

                <form action="<c:url value='/app/login' />" method="post" novalidate>
                    <div class="mb-3">
                        <label for="username" class="form-label">Username</label>
                        <input type="text" class="form-control" id="username" name="username"
                               value="<c:out value='${prefilledUsername}' />"
                               placeholder="Enter your username" required autofocus>
                    </div>

                    <div class="mb-3">
                        <label for="password" class="form-label">Password</label>
                        <input type="password" class="form-control" id="password" name="password"
                               placeholder="Enter your password" required>
                    </div>

                    <div class="form-check mb-3">
                        <input class="form-check-input" type="checkbox" id="rememberMe" name="rememberMe"
                               ${not empty cookie.bookverseRememberUser.value ? 'checked' : ''}>
                        <label class="form-check-label small" for="rememberMe">
                            Remember my username for 7 days
                        </label>
                    </div>

                    <button type="submit" class="btn btn-primary w-100">Login</button>
                </form>

                <p class="text-center small text-muted mt-3 mb-0">
                    New to the library?
                    <a href="<c:url value='/app/register' />">Create a member account</a>
                </p>
            </div>
        </div>

        <div class="card border-0 bg-white shadow-sm mt-3">
            <div class="card-body py-3 px-4 small">
                <div class="fw-semibold mb-1">Demo accounts</div>
                <div class="d-flex justify-content-between text-muted">
                    <span>Member</span>
                    <span><code>amaya</code> / <code>member123</code></span>
                </div>
                <div class="d-flex justify-content-between text-muted">
                    <span>Member</span>
                    <span><code>kasun</code> / <code>member123</code></span>
                </div>
                <div class="d-flex justify-content-between text-muted">
                    <span>Librarian</span>
                    <span><code>librarian</code> / <code>admin123</code></span>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp" />
