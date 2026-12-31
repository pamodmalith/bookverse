<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="https://bookverse.pamod.org/tags" prefix="bv" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="ui" %>

<jsp:include page="/WEB-INF/views/header.jsp">
    <jsp:param name="pageTitle" value="Home" />
    <jsp:param name="activePage" value="home" />
</jsp:include>

<div class="p-4 mb-4 bg-white rounded-3 border shadow-sm">
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2">
        <div>
            <h1 class="h3 mb-1">
                Welcome back, <c:out value="${sessionScope.currentUser.fullName}" />
            </h1>
            <p class="text-muted mb-0">
                <c:choose>
                    <c:when test="${sessionScope.currentUser.role == 'LIBRARIAN'}">
                        You are signed in as a librarian. Manage the catalogue and post announcements for members.
                    </c:when>
                    <c:otherwise>
                        Browse the catalogue, manage your reservations, and review your reading history.
                    </c:otherwise>
                </c:choose>
            </p>
        </div>
        <div class="align-self-start align-self-md-center fs-6">
            <bv:statusBadge status="${sessionScope.currentUser.role}" />
        </div>
    </div>
</div>

<div class="row g-3 mb-4">
    <div class="col-6 col-lg-3">
        <div class="card border-0 shadow-sm h-100">
            <div class="card-body">
                <div class="text-muted small">Total Books</div>
                <div class="display-6 fw-semibold"><c:out value="${requestScope.totalBooks}" /></div>
            </div>
        </div>
    </div>
    <div class="col-6 col-lg-3">
        <div class="card border-0 shadow-sm h-100">
            <div class="card-body">
                <div class="text-muted small">Available Now</div>
                <div class="display-6 fw-semibold text-success"><c:out value="${requestScope.availableBooks}" /></div>
            </div>
        </div>
    </div>
    <div class="col-6 col-lg-3">
        <div class="card border-0 shadow-sm h-100">
            <div class="card-body">
                <div class="text-muted small">My Active Records</div>
                <div class="display-6 fw-semibold text-primary"><c:out value="${requestScope.myActiveCount}" /></div>
            </div>
        </div>
    </div>
    <div class="col-6 col-lg-3">
        <div class="card border-0 shadow-sm h-100">
            <div class="card-body">
                <div class="text-muted small">Announcements</div>
                <div class="display-6 fw-semibold text-secondary"><c:out value="${requestScope.announcementCount}" /></div>
            </div>
        </div>
    </div>
</div>

<div class="row g-4">
    <div class="col-lg-5">
        <div class="card border-0 shadow-sm h-100">
            <div class="card-header bg-white fw-semibold">Quick Links</div>
            <div class="list-group list-group-flush">
                <a class="list-group-item list-group-item-action" href="<c:url value='/app/catalogue' />">
                    Browse Book Catalogue
                </a>
                <a class="list-group-item list-group-item-action" href="<c:url value='/app/reservations' />">
                    View My Reservations &amp; Loans
                </a>
                <a class="list-group-item list-group-item-action" href="<c:url value='/app/history' />">
                    View Reading History
                </a>
                <a class="list-group-item list-group-item-action" href="<c:url value='/app/announcements' />">
                    Read Library Announcements
                </a>
                <c:if test="${sessionScope.currentUser.role == 'LIBRARIAN'}">
                    <a class="list-group-item list-group-item-action fw-semibold text-primary"
                       href="<c:url value='/app/manage-books' />">
                        Manage Books (Librarian)
                    </a>
                </c:if>
            </div>
        </div>
    </div>

    <div class="col-lg-7">
        <div class="card border-0 shadow-sm h-100">
            <div class="card-header bg-white fw-semibold">Recent Announcements</div>
            <div class="card-body">
                <c:choose>
                    <c:when test="${not empty requestScope.recentAnnouncements}">
                        <c:forEach var="notice" items="${requestScope.recentAnnouncements}" varStatus="loop">
                            <div class="${not loop.last ? 'pb-3 mb-3 border-bottom' : ''}">
                                <div class="d-flex justify-content-between align-items-center mb-1">
                                    <strong><c:out value="${notice.title}" /></strong>
                                    <bv:statusBadge status="${notice.priority}" />
                                </div>
                                <p class="small text-muted mb-1"><c:out value="${notice.message}" /></p>
                                <div class="small text-secondary">
                                    Posted by <c:out value="${notice.postedBy}" /> on <c:out value="${notice.postedDate}" />
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <p class="text-muted mb-0">No announcements yet.</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<section class="mt-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="h5 mb-0">Featured Books</h2>
        <a href="<c:url value='/app/catalogue' />" class="btn btn-sm btn-outline-primary">
            View Full Catalogue
        </a>
    </div>

    <div class="row g-3">
        <c:forEach var="book" items="${requestScope.featuredBooks}">
            <div class="col-md-6 col-lg-3">
                <ui:bookCard book="${book}">
                    <jsp:attribute name="actions">
                        <c:url var="detailsUrl" value="/app/book">
                            <c:param name="id" value="${book.id}" />
                        </c:url>
                        <a href="${detailsUrl}" class="btn btn-sm btn-outline-primary">Details</a>
                    </jsp:attribute>
                </ui:bookCard>
            </div>
        </c:forEach>
    </div>
</section>

<jsp:include page="/WEB-INF/views/footer.jsp" />
