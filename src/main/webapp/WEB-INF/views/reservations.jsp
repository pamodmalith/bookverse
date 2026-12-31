<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="https://bookverse.pamod.org/tags" prefix="bv" %>

<jsp:include page="/WEB-INF/views/header.jsp">
    <jsp:param name="pageTitle" value="My Reservations" />
    <jsp:param name="activePage" value="reservations" />
</jsp:include>

<div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2 mb-3">
    <div>
        <h1 class="h3 mb-1">My Reservations &amp; Borrowing Records</h1>
        <p class="text-muted small mb-0">
            Showing active records for <strong><c:out value="${sessionScope.currentUser.fullName}" /></strong> only.
        </p>
    </div>
    <a href="<c:url value='/app/history' />" class="btn btn-sm btn-outline-secondary align-self-start">
        View Reading History
    </a>
</div>

<c:if test="${param.reserved == '1'}">
    <div class="alert alert-success py-2 small" role="alert">
        Book reserved successfully. Please collect it before the due date.
    </div>
</c:if>

<c:if test="${param.cancelled == '1'}">
    <div class="alert alert-info py-2 small" role="alert">
        Your reservation has been cancelled and the copy is available again.
    </div>
</c:if>

<c:if test="${param.cancelError == '1'}">
    <div class="alert alert-danger py-2 small" role="alert">
        That reservation could not be cancelled. Only your own active reservations can be cancelled.
    </div>
</c:if>

<c:choose>
    <c:when test="${not empty requestScope.activeRecords}">
        <div class="card border-0 shadow-sm">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-light small">
                        <tr>
                            <th>Book</th>
                            <th>Status</th>
                            <th>Date</th>
                            <th>Due Date</th>
                            <th class="text-end">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="record" items="${requestScope.activeRecords}">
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
                                <td class="small"><c:out value="${record.dueDate}" /></td>
                                <td class="text-end">
                                    <c:choose>
                                        <c:when test="${record.status == 'RESERVED'}">
                                            <form action="<c:url value='/app/reservations/cancel' />"
                                                  method="post" class="d-inline">
                                                <input type="hidden" name="reservationId" value="${record.id}">
                                                <button type="submit" class="btn btn-sm btn-outline-danger">
                                                    Cancel
                                                </button>
                                            </form>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="small text-muted">Return at desk</span>
                                        </c:otherwise>
                                    </c:choose>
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
                <h2 class="h5 mb-2">No active reservations or loans</h2>
                <p class="text-muted small mb-3">
                    Browse the catalogue to reserve an available book.
                </p>
                <a href="<c:url value='/app/catalogue' />" class="btn btn-primary btn-sm">
                    Browse Catalogue
                </a>
            </div>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="/WEB-INF/views/footer.jsp" />
