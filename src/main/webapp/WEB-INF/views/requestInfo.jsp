<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="https://bookverse.pamod.org/tags" prefix="bv" %>

<%-- Page-scoped variable used below to demonstrate pageScope --%>
<c:set var="pageNote" value="This attribute lives only for this JSP page render." scope="page" />

<jsp:include page="/WEB-INF/views/header.jsp">
    <jsp:param name="pageTitle" value="Request Info" />
    <jsp:param name="activePage" value="requestInfo" />
</jsp:include>

<div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2 mb-3">
    <div>
        <h1 class="h3 mb-1">EL Implicit Objects &amp; Scope Audit</h1>
        <p class="text-muted small mb-0">
            Demonstrates all 11 EL implicit objects and both <code>.</code> and <code>[]</code> operators
            without Java scriptlets.
        </p>
    </div>
    <c:url var="sampleUrl" value="/app/request-info">
        <c:param name="sample" value="BookVerse" />
        <c:param name="tag" value="jsp" />
        <c:param name="tag" value="el" />
    </c:url>
    <a href="${sampleUrl}" class="btn btn-sm btn-outline-primary align-self-start">
        Load Sample Query Params
    </a>
</div>

<div class="row g-4">
    <%-- 1. Four scopes --%>
    <div class="col-lg-6">
        <div class="card border-0 shadow-sm h-100">
            <div class="card-header bg-white fw-semibold">Scopes (page, request, session, application)</div>
            <div class="card-body small">
                <dl class="row mb-0">
                    <dt class="col-sm-4 text-muted">pageScope</dt>
                    <dd class="col-sm-8">
                        <code>\${pageScope.pageNote}</code><br>
                        <c:out value="${pageScope.pageNote}" />
                    </dd>

                    <dt class="col-sm-4 text-muted">requestScope</dt>
                    <dd class="col-sm-8">
                        <code>\${requestScope.requestAuditNote}</code><br>
                        <c:out value="${requestScope.requestAuditNote}" />
                        (<c:out value="${requestScope['bookCount']}" /> books,
                        <c:out value="${requestScope['memberCount']}" /> members)
                    </dd>

                    <dt class="col-sm-4 text-muted">sessionScope</dt>
                    <dd class="col-sm-8">
                        <code>\${sessionScope.currentUser.fullName}</code><br>
                        <c:out value="${sessionScope.currentUser.fullName}" />
                        <bv:statusBadge status="${sessionScope.currentUser.role}" />
                    </dd>

                    <dt class="col-sm-4 text-muted">applicationScope</dt>
                    <dd class="col-sm-8 mb-0">
                        <code>\${applicationScope.libraryService.totalBookCount}</code><br>
                        <c:out value="${applicationScope.libraryService.totalBookCount}" /> total books,
                        <c:out value="${applicationScope.libraryService.availableBookCount}" /> available
                    </dd>
                </dl>
            </div>
        </div>
    </div>

    <%-- 2. initParam & pageContext --%>
    <div class="col-lg-6">
        <div class="card border-0 shadow-sm h-100">
            <div class="card-header bg-white fw-semibold">initParam &amp; pageContext</div>
            <div class="card-body small">
                <dl class="row mb-0">
                    <dt class="col-sm-4 text-muted">initParam</dt>
                    <dd class="col-sm-8">
                        <code>libraryName</code>: <c:out value="${initParam.libraryName}" /><br>
                        <code>libraryTagline</code>: <c:out value="${initParam['libraryTagline']}" />
                    </dd>

                    <dt class="col-sm-4 text-muted">pageContext</dt>
                    <dd class="col-sm-8 mb-0">
                        Method: <code><c:out value="${pageContext.request.method}" /></code><br>
                        Context Path: <code><c:out value="${pageContext.request.contextPath}" /></code><br>
                        Request URI: <code><c:out value="${pageContext.request.requestURI}" /></code><br>
                        Session ID: <code><c:out value="${pageContext.session.id}" /></code><br>
                        Servlet Info: <code><c:out value="${pageContext.servletContext.serverInfo}" /></code>
                    </dd>
                </dl>
            </div>
        </div>
    </div>

    <%-- 3. param & paramValues --%>
    <div class="col-lg-6">
        <div class="card border-0 shadow-sm h-100">
            <div class="card-header bg-white fw-semibold">param &amp; paramValues</div>
            <div class="card-body small">
                <p class="mb-2">
                    <strong>param.sample:</strong>
                    <c:out value="${not empty param.sample ? param.sample : '(none — click Load Sample Query Params)'}" />
                </p>
                <p class="mb-2">
                    <strong>paramValues['tag']:</strong>
                    <c:choose>
                        <c:when test="${not empty paramValues['tag']}">
                            <c:forEach var="tagValue" items="${paramValues['tag']}">
                                <span class="badge bg-info text-dark me-1">
                                    <c:out value="${tagValue}" />
                                </span>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <span class="text-muted">(none)</span>
                        </c:otherwise>
                    </c:choose>
                </p>
                <div class="text-muted">
                    Uses both <code>param.sample</code> (dot operator) and <code>paramValues['tag']</code> (bracket operator).
                </div>
            </div>
        </div>
    </div>

    <%-- 4. cookie --%>
    <div class="col-lg-6">
        <div class="card border-0 shadow-sm h-100">
            <div class="card-header bg-white fw-semibold">cookie</div>
            <div class="card-body small">
                <p class="mb-2">
                    <strong>cookie.bookverseRememberUser.value:</strong>
                    <code><c:out value="${not empty cookie.bookverseRememberUser.value ? cookie.bookverseRememberUser.value : '(not set)'}" /></code>
                </p>
                <div class="fw-semibold mb-1">All cookies sent by browser:</div>
                <c:choose>
                    <c:when test="${not empty cookie}">
                        <ul class="mb-0 ps-3">
                            <c:forEach var="entry" items="${cookie}">
                                <li>
                                    <code><c:out value="${entry.key}" /></code> =
                                    <code><c:out value="${entry.value.value}" /></code>
                                </li>
                            </c:forEach>
                        </ul>
                    </c:when>
                    <c:otherwise>
                        <span class="text-muted">No cookies received.</span>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <%-- 5. header & headerValues --%>
    <div class="col-12">
        <div class="card border-0 shadow-sm">
            <div class="card-header bg-white fw-semibold">header &amp; headerValues</div>
            <div class="card-body small">
                <div class="row g-3 mb-3">
                    <div class="col-md-6">
                        <strong>header['User-Agent']</strong> (single value, <code>[]</code> operator):<br>
                        <code class="text-break"><c:out value="${header['User-Agent']}" /></code>
                    </div>
                    <div class="col-md-6">
                        <strong>header.host</strong> (single value, <code>.</code> operator):<br>
                        <code><c:out value="${header.host}" /></code>
                    </div>
                </div>

                <div class="table-responsive">
                    <table class="table table-sm table-striped align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th style="width: 25%;">Header Name</th>
                                <th>Values (<code>headerValues</code>)</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="entry" items="${headerValues}">
                                <tr>
                                    <td><code><c:out value="${entry.key}" /></code></td>
                                    <td class="text-break">
                                        <c:forEach var="val" items="${entry.value}" varStatus="st">
                                            <c:out value="${val}" /><c:if test="${not st.last}">, </c:if>
                                        </c:forEach>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp" />
