<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="https://bookverse.pamod.org/tags" prefix="bv" %>

<jsp:include page="/WEB-INF/views/header.jsp">
    <jsp:param name="pageTitle" value="Reading History" />
    <jsp:param name="activePage" value="history" />
</jsp:include>

<div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2 mb-3">
    <div>
        <h1 class="h3 mb-1">My Reading History</h1>
        <p class="text-muted small mb-0">
            Past returned books and cancelled reservations for
            <strong><c:out value="${sessionScope.currentUser.fullName}" /></strong>.
        </p>
    </div>
    <a href="<c:url value='/app/reservations' />" class="btn btn-sm btn-outline-secondary align-self-start">
        Back to Active Records
    </a>
</div>

<c:choose>
    <c:when test="${not empty requestScope.historyRecords}">
        <div class="card border-0 shadow-sm">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-light small">
                        <tr>
                            <th>Book</th>
                            <th>Status</th>
                            <th>Requested Date</th>
                            <th>Due Date</th>
                            <th>Returned Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="record" items="${requestScope.historyRecords}">
                            <tr>
                                <td>
                                    <c:url var="bookUrl" value="/app/book">
                                        <c:param name="id" value="${record.bookId}" />
                                    </c:url>
                                    <a href="${bookUrl}" class="fw-semibold text-decoration-none">
                                        <c:out value="${record.bookTitle}" />
                                    </a>
                                </td>
                                <td>
                                    <bv:statusBadge status="${record.status}" />
                                </td>
                                <td class="small"><c:out value="${record.reservedDate}" /></td>
                                <td class="small">
                                    <c:out value="${not empty record.dueDate ? record.dueDate : '—'}" />
                                </td>
                                <td class="small">
                                    <c:out value="${not empty record.returnedDate ? record.returnedDate : '—'}" />
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </c:when>
    <c:otherwise>
        <div class="card border-0 shadow-sm text-center py-5">
            <div class="card-body">
                <h2 class="h5 mb-2">No reading history yet</h2>
                <p class="text-muted small mb-3">
                    Returned books and cancelled reservations will appear here.
                </p>
                <a href="<c:url value='/app/catalogue' />" class="btn btn-primary btn-sm">
                    Browse Catalogue
                </a>
            </div>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="/WEB-INF/views/footer.jsp" />
