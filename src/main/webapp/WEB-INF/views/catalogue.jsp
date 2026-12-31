<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="https://bookverse.pamod.org/tags" prefix="bv" %>
<%@ taglib tagdir="/WEB-INF/tags" prefix="ui" %>

<jsp:include page="/WEB-INF/views/header.jsp">
    <jsp:param name="pageTitle" value="Catalogue" />
    <jsp:param name="activePage" value="catalogue" />
</jsp:include>

<div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2 mb-3">
    <div>
        <h1 class="h3 mb-1">Book Catalogue</h1>
        <p class="text-muted small mb-0">
            Showing <strong><c:out value="${requestScope.resultCount}" /></strong>
            of <strong><c:out value="${requestScope.totalCount}" /></strong> books.
        </p>
    </div>
    <c:if test="${not empty param.q or not empty paramValues.category}">
        <a href="<c:url value='/app/catalogue' />" class="btn btn-sm btn-outline-secondary align-self-start">
            Clear All Filters
        </a>
    </c:if>
</div>

<div class="card border-0 shadow-sm mb-4">
    <div class="card-body">
        <form action="<c:url value='/app/catalogue' />" method="get">
            <div class="row g-3 align-items-end">
                <div class="col-md-6 col-lg-5">
                    <label for="searchQuery" class="form-label small fw-semibold">Search by title, author, or ISBN</label>
                    <input type="text" class="form-control" id="searchQuery" name="q"
                           value="<c:out value='${requestScope.searchQuery}' />"
                           placeholder="e.g. Java, Herbert, 978-013">
                </div>

                <div class="col-md-6 col-lg-5">
                    <div class="form-label small fw-semibold">Filter by category</div>
                    <div class="d-flex flex-wrap gap-3 pt-1">
                        <c:forEach var="cat" items="${requestScope.categories}" varStatus="st">
                            <div class="form-check">
                                <%-- Uses EL bracket operator [] to look up each dynamic category key --%>
                                <input class="form-check-input" type="checkbox" name="category"
                                       id="cat_${st.index}" value="<c:out value='${cat}' />"
                                       ${requestScope.selectedCategoryMap[cat] ? 'checked' : ''}>
                                <label class="form-check-label small" for="cat_${st.index}">
                                    <c:out value="${cat}" />
                                </label>
                            </div>
                        </c:forEach>
                    </div>
                </div>

                <div class="col-lg-2 d-grid">
                    <button type="submit" class="btn btn-primary">Search</button>
                </div>
            </div>
        </form>

        <c:if test="${not empty param.q or not empty paramValues.category}">
            <div class="mt-3 pt-3 border-top d-flex flex-wrap align-items-center gap-2 small">
                <span class="text-muted">Active filters:</span>
                <c:if test="${not empty param.q}">
                    <span class="badge bg-light text-dark border">
                        Search: &ldquo;<c:out value="${param.q}" />&rdquo;
                    </span>
                </c:if>
                <c:forEach var="pickedCategory" items="${paramValues.category}">
                    <span class="badge bg-info text-dark">
                        <c:out value="${pickedCategory}" />
                    </span>
                </c:forEach>
            </div>
        </c:if>
    </div>
</div>

<c:choose>
    <c:when test="${not empty requestScope.books}">
        <div class="row g-3">
            <c:forEach var="book" items="${requestScope.books}">
                <div class="col-md-6 col-lg-4">
                    <ui:bookCard book="${book}">
                        <jsp:attribute name="actions">
                            <c:url var="bookDetailsUrl" value="/app/book">
                                <c:param name="id" value="${book.id}" />
                            </c:url>
                            <a href="${bookDetailsUrl}" class="btn btn-sm btn-outline-primary">
                                View Details
                            </a>
                        </jsp:attribute>
                    </ui:bookCard>
                </div>
            </c:forEach>
        </div>
    </c:when>
    <c:otherwise>
        <div class="card border-0 shadow-sm text-center py-5">
            <div class="card-body">
                <h2 class="h5 mb-2">No books matched your filters</h2>
                <p class="text-muted small mb-3">
                    Try a broader search term or uncheck one of the selected categories.
                </p>
                <a href="<c:url value='/app/catalogue' />" class="btn btn-primary btn-sm">
                    Reset Catalogue Filters
                </a>
            </div>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="/WEB-INF/views/footer.jsp" />
