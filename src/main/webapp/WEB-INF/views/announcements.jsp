<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="https://bookverse.pamod.org/tags" prefix="bv" %>

<jsp:include page="/WEB-INF/views/header.jsp">
    <jsp:param name="pageTitle" value="Announcements" />
    <jsp:param name="activePage" value="announcements" />
</jsp:include>

<div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2 mb-3">
    <div>
        <h1 class="h3 mb-1">Library Announcements</h1>
        <p class="text-muted small mb-0">
            Latest notices, opening hours, and new arrivals from the library team.
        </p>
    </div>
    <c:if test="${sessionScope.currentUser.role == 'LIBRARIAN'}">
        <span class="align-self-start align-self-md-center">
            <bv:statusBadge status="LIBRARIAN" />
        </span>
    </c:if>
</div>

<c:if test="${param.added == '1'}">
    <div class="alert alert-success py-2 small" role="alert">
        Announcement posted and now visible to all members.
    </div>
</c:if>

<c:if test="${sessionScope.currentUser.role == 'LIBRARIAN'}">
    <div class="card border-0 shadow-sm mb-4">
        <div class="card-header bg-white fw-semibold">Post a New Announcement</div>
        <div class="card-body">
            <c:if test="${not empty requestScope.noticeErrors}">
                <div class="alert alert-danger py-2 small" role="alert">
                    Please fix the highlighted fields before posting.
                </div>
            </c:if>

            <form action="<c:url value='/app/announcements/add' />" method="post" novalidate>
                <div class="row g-3 mb-3">
                    <div class="col-md-8">
                        <label for="title" class="form-label small fw-semibold">Title</label>
                        <input type="text"
                               class="form-control ${not empty requestScope.noticeErrors['title'] ? 'is-invalid' : ''}"
                               id="title" name="title"
                               value="<c:out value='${requestScope.noticeValues.title}' />"
                               placeholder="e.g. Exam Week Extended Hours">
                        <c:if test="${not empty requestScope.noticeErrors['title']}">
                            <div class="invalid-feedback">
                                <c:out value="${requestScope.noticeErrors['title']}" />
                            </div>
                        </c:if>
                    </div>

                    <div class="col-md-4">
                        <label for="priority" class="form-label small fw-semibold">Priority</label>
                        <select class="form-select" id="priority" name="priority">
                            <option value="NORMAL" ${requestScope.noticeValues.priority != 'IMPORTANT' ? 'selected' : ''}>
                                Normal
                            </option>
                            <option value="IMPORTANT" ${requestScope.noticeValues.priority == 'IMPORTANT' ? 'selected' : ''}>
                                Important
                            </option>
                        </select>
                    </div>
                </div>

                <div class="mb-3">
                    <label for="message" class="form-label small fw-semibold">Message</label>
                    <textarea class="form-control ${not empty requestScope.noticeErrors['message'] ? 'is-invalid' : ''}"
                              id="message" name="message" rows="3"
                              placeholder="Write the notice details for library members..."><c:out value="${requestScope.noticeValues.message}" /></textarea>
                    <c:if test="${not empty requestScope.noticeErrors['message']}">
                        <div class="invalid-feedback">
                            <c:out value="${requestScope.noticeErrors['message']}" />
                        </div>
                    </c:if>
                </div>

                <button type="submit" class="btn btn-primary btn-sm">Post Announcement</button>
            </form>
        </div>
    </div>
</c:if>

<c:choose>
    <c:when test="${not empty requestScope.announcements}">
        <div class="d-flex flex-column gap-3">
            <c:forEach var="notice" items="${requestScope.announcements}">
                <div class="card border-0 shadow-sm">
                    <div class="card-body">
                        <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-2">
                            <h2 class="h6 fw-semibold mb-0">
                                <c:out value="${notice.title}" />
                            </h2>
                            <bv:statusBadge status="${notice.priority}" />
                        </div>
                        <p class="mb-2"><c:out value="${notice.message}" /></p>
                        <div class="small text-muted">
                            Posted by <c:out value="${notice.postedBy}" />
                            on <c:out value="${notice.postedDate}" />
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:when>
    <c:otherwise>
        <div class="card border-0 shadow-sm text-center py-5">
            <div class="card-body">
                <p class="text-muted mb-0">No announcements have been posted yet.</p>
            </div>
        </div>
    </c:otherwise>
</c:choose>

<jsp:include page="/WEB-INF/views/footer.jsp" />
