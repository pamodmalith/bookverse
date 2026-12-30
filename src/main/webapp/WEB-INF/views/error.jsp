<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/views/header.jsp">
    <jsp:param name="pageTitle" value="Error" />
</jsp:include>

<%-- Read container error attributes via bracket operator because their names contain dots --%>
<c:set var="statusCode" value="${requestScope['jakarta.servlet.error.status_code']}" />
<c:set var="errorUri" value="${requestScope['jakarta.servlet.error.request_uri']}" />
<c:set var="errorMessage" value="${requestScope['jakarta.servlet.error.message']}" />

<div class="row justify-content-center py-5">
    <div class="col-md-8 col-lg-6">
        <div class="card border-0 shadow-sm text-center p-4">
            <div class="card-body">
                <div class="display-4 fw-bold text-primary mb-2">
                    <c:choose>
                        <c:when test="${not empty statusCode}">
                            <c:out value="${statusCode}" />
                        </c:when>
                        <c:otherwise>Error</c:otherwise>
                    </c:choose>
                </div>

                <c:choose>
                    <c:when test="${statusCode == 404}">
                        <h1 class="h4 mb-3">Page Not Found</h1>
                        <p class="text-muted mb-3">
                            We could not find the page you requested. It may have been moved,
                            or the route may not exist yet.
                        </p>
                    </c:when>
                    <c:when test="${statusCode == 403}">
                        <h1 class="h4 mb-3">Access Denied</h1>
                        <p class="text-muted mb-3">
                            You do not have permission to open this page with your current role.
                        </p>
                    </c:when>
                    <c:when test="${statusCode == 500}">
                        <h1 class="h4 mb-3">Something Went Wrong</h1>
                        <p class="text-muted mb-3">
                            An unexpected server error occurred while processing your request.
                            Please try again in a moment.
                        </p>
                    </c:when>
                    <c:otherwise>
                        <h1 class="h4 mb-3">Unexpected Error</h1>
                        <p class="text-muted mb-3">
                            We were unable to complete your request.
                        </p>
                    </c:otherwise>
                </c:choose>

                <c:if test="${not empty errorUri}">
                    <p class="small text-secondary mb-2">
                        Requested path: <code><c:out value="${errorUri}" /></code>
                    </p>
                </c:if>

                <c:if test="${not empty errorMessage and statusCode != 500}">
                    <p class="small text-secondary mb-4">
                        <c:out value="${errorMessage}" />
                    </p>
                </c:if>

                <div class="d-flex justify-content-center gap-2 mt-4">
                    <a href="<c:url value='/app/login' />" class="btn btn-primary">Go to Login</a>
                    <a href="<c:url value='/app/home' />" class="btn btn-outline-secondary">Back to Home</a>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp" />
