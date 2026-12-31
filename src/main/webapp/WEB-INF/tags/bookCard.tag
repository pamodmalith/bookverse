<%@ tag description="Reusable Bootstrap card for displaying a Book bean" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="https://bookverse.pamod.org/tags" prefix="bv" %>

<%@ attribute name="book" type="org.pamod.bookverse.model.Book" required="true" rtexprvalue="true" %>
<%-- Fragment attribute lets each page inject its own buttons via jsp:attribute --%>
<%@ attribute name="actions" fragment="true" required="false" %>

<div class="card border-0 shadow-sm h-100">
    <div class="card-body d-flex flex-column">
        <div class="d-flex justify-content-between align-items-start gap-2 mb-2">
            <span class="badge bg-light text-dark border">
                <c:out value="${book.category}" />
            </span>
            <bv:statusBadge status="${book.status}" />
        </div>

        <h3 class="h6 fw-semibold mb-1">
            <c:out value="${book.title}" />
        </h3>
        <div class="small text-muted mb-2">
            by <c:out value="${book.author}" /> &middot; <c:out value="${book.publicationYear}" />
        </div>

        <p class="small text-secondary flex-grow-1 mb-3">
            <c:out value="${book.description}" />
        </p>

        <div class="d-flex justify-content-between align-items-center pt-2 border-top small">
            <span class="text-muted">
                <c:out value="${book.availableCopies}" /> / <c:out value="${book.totalCopies}" /> available
            </span>
            <div>
                <jsp:invoke fragment="actions" />
            </div>
        </div>
    </div>
</div>
