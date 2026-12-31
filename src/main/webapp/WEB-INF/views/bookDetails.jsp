<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="https://bookverse.pamod.org/tags" prefix="bv" %>

<jsp:include page="/WEB-INF/views/header.jsp">
    <jsp:param name="pageTitle" value="${requestScope.book.title}" />
    <jsp:param name="activePage" value="catalogue" />
</jsp:include>

<nav aria-label="breadcrumb" class="mb-3">
    <ol class="breadcrumb small mb-0">
        <li class="breadcrumb-item"><a href="<c:url value='/app/home' />">Home</a></li>
        <li class="breadcrumb-item"><a href="<c:url value='/app/catalogue' />">Catalogue</a></li>
        <li class="breadcrumb-item active" aria-current="page">
            <c:out value="${requestScope.book.title}" />
        </li>
    </ol>
</nav>

<div class="card border-0 shadow-sm">
    <div class="card-body p-4">
        <div class="d-flex flex-wrap justify-content-between align-items-start gap-2 mb-3">
            <div>
                <span class="badge bg-light text-dark border mb-2">
                    <c:out value="${requestScope.book.category}" />
                </span>
                <h1 class="h3 fw-semibold mb-1">
                    <c:out value="${requestScope.book.title}" />
                </h1>
                <%-- Demonstrates EL bracket operator [] alongside dot operator . --%>
                <p class="text-muted mb-0">
                    by <c:out value="${requestScope.book['author']}" />
                </p>
            </div>
            <div class="fs-6">
                <bv:statusBadge status="${requestScope.book.status}" />
            </div>
        </div>

        <p class="mb-4">
            <c:out value="${requestScope.book.description}" />
        </p>

        <dl class="row small border-top pt-3 mb-4">
            <dt class="col-sm-3 text-muted">ISBN</dt>
            <dd class="col-sm-9"><code><c:out value="${requestScope.book['isbn']}" /></code></dd>

            <dt class="col-sm-3 text-muted">Publication Year</dt>
            <dd class="col-sm-9"><c:out value="${requestScope.book.publicationYear}" /></dd>

            <dt class="col-sm-3 text-muted">Total Copies</dt>
            <dd class="col-sm-9"><c:out value="${requestScope.book.totalCopies}" /></dd>

            <dt class="col-sm-3 text-muted">Available Copies</dt>
            <dd class="col-sm-9">
                <c:out value="${requestScope.book.availableCopies}" />
            </dd>

            <dt class="col-sm-3 text-muted">Catalogue ID</dt>
            <dd class="col-sm-9">#<c:out value="${requestScope.book.id}" /></dd>
        </dl>

        <c:choose>
            <c:when test="${requestScope.book.availableCopies > 0}">
                <div class="alert alert-success py-2 small mb-4" role="alert">
                    This book is currently available in the library.
                    Reservation controls will be added in Step 9.
                </div>
            </c:when>
            <c:otherwise>
                <div class="alert alert-warning py-2 small mb-4" role="alert">
                    All copies are currently reserved or borrowed. Please check back later.
                </div>
            </c:otherwise>
        </c:choose>

        <div class="d-flex flex-wrap gap-2">
            <a href="<c:url value='/app/catalogue' />" class="btn btn-outline-secondary">
                Back to Catalogue
            </a>
            <a href="<c:url value='/app/home' />" class="btn btn-outline-primary">
                Back to Home
            </a>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp" />
