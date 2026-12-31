<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<%-- Standard actions populate a request-scoped Member bean from the forwarded POST parameters --%>
<jsp:useBean id="newMember" class="org.pamod.bookverse.model.Member" scope="request" />
<jsp:setProperty name="newMember" property="*" />
<%-- Force MEMBER role after property="*" so a tampered role parameter is never displayed as LIBRARIAN --%>
<jsp:setProperty name="newMember" property="role" value="MEMBER" />

<jsp:include page="/WEB-INF/views/header.jsp">
    <jsp:param name="pageTitle" value="Registration Confirmed" />
    <jsp:param name="activePage" value="register" />
</jsp:include>

<div class="row justify-content-center py-4">
    <div class="col-md-8 col-lg-6">
        <div class="card border-0 shadow-sm">
            <div class="card-body p-4">
                <div class="alert alert-success py-2 small mb-3" role="alert">
                    Your member account has been created successfully. You can sign in right away.
                </div>

                <h1 class="h4 fw-semibold mb-3">Welcome to BookVerse</h1>

                <dl class="row mb-4 small">
                    <dt class="col-sm-4 text-muted">Member ID</dt>
                    <dd class="col-sm-8">#<c:out value="${requestScope.registeredId}" /></dd>

                    <dt class="col-sm-4 text-muted">Full Name</dt>
                    <dd class="col-sm-8"><jsp:getProperty name="newMember" property="fullName" /></dd>

                    <dt class="col-sm-4 text-muted">Username</dt>
                    <dd class="col-sm-8"><jsp:getProperty name="newMember" property="username" /></dd>

                    <dt class="col-sm-4 text-muted">Email</dt>
                    <dd class="col-sm-8"><jsp:getProperty name="newMember" property="email" /></dd>

                    <dt class="col-sm-4 text-muted">Phone</dt>
                    <dd class="col-sm-8"><jsp:getProperty name="newMember" property="phone" /></dd>

                    <dt class="col-sm-4 text-muted">Assigned Role</dt>
                    <dd class="col-sm-8">
                        <span class="badge bg-info text-dark">
                            <jsp:getProperty name="newMember" property="role" />
                        </span>
                    </dd>

                    <dt class="col-sm-4 text-muted">Joined Date</dt>
                    <dd class="col-sm-8"><c:out value="${requestScope.registeredDate}" /></dd>
                </dl>

                <div class="d-flex gap-2">
                    <a href="<c:url value='/app/login' />" class="btn btn-primary">Go to Login</a>
                    <a href="<c:url value='/app/register' />" class="btn btn-outline-secondary">Register Another</a>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp" />
