<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="https://bookverse.pamod.org/tags" prefix="bv" %>

<jsp:include page="/WEB-INF/views/header.jsp">
    <jsp:param name="pageTitle" value="Manage Books" />
    <jsp:param name="activePage" value="manageBooks" />
</jsp:include>

<div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2 mb-3">
    <div>
        <h1 class="h3 mb-1">Manage Books</h1>
        <p class="text-muted small mb-0">
            Add new titles or remove books from the shared catalogue. Changes appear immediately for members.
        </p>
    </div>
    <a href="<c:url value='/app/catalogue' />" class="btn btn-sm btn-outline-secondary align-self-start">
        View Public Catalogue
    </a>
</div>

<c:if test="${param.added == '1'}">
    <div class="alert alert-success py-2 small" role="alert">
        Book added to the catalogue.
    </div>
</c:if>

<c:if test="${param.removed == '1'}">
    <div class="alert alert-info py-2 small" role="alert">
        Book removed from the catalogue.
    </div>
</c:if>

<c:if test="${param.removeError == '1'}">
    <div class="alert alert-danger py-2 small" role="alert">
        Could not remove that book. It may have already been removed.
    </div>
</c:if>

<c:if test="${param.removeError == 'active'}">
    <div class="alert alert-warning py-2 small" role="alert">
        Cannot remove this book because it currently has an active RESERVED or BORROWED record.
    </div>
</c:if>

<div class="card border-0 shadow-sm mb-4">
    <div class="card-header bg-white fw-semibold">Add a New Book</div>
    <div class="card-body">
        <c:if test="${not empty requestScope.bookErrors}">
            <div class="alert alert-danger py-2 small" role="alert">
                Please fix the highlighted fields and try again.
            </div>
        </c:if>

        <form action="<c:url value='/app/manage-books/add' />" method="post" novalidate>
            <div class="row g-3 mb-3">
                <div class="col-md-6">
                    <label for="title" class="form-label small fw-semibold">Title</label>
                    <input type="text"
                           class="form-control ${not empty requestScope.bookErrors['title'] ? 'is-invalid' : ''}"
                           id="title" name="title"
                           value="<c:out value='${requestScope.bookValues.title}' />"
                           placeholder="e.g. Design Patterns">
                    <c:if test="${not empty requestScope.bookErrors['title']}">
                        <div class="invalid-feedback">
                            <c:out value="${requestScope.bookErrors['title']}" />
                        </div>
                    </c:if>
                </div>

                <div class="col-md-6">
                    <label for="author" class="form-label small fw-semibold">Author</label>
                    <input type="text"
                           class="form-control ${not empty requestScope.bookErrors['author'] ? 'is-invalid' : ''}"
                           id="author" name="author"
                           value="<c:out value='${requestScope.bookValues.author}' />"
                           placeholder="e.g. Erich Gamma">
                    <c:if test="${not empty requestScope.bookErrors['author']}">
                        <div class="invalid-feedback">
                            <c:out value="${requestScope.bookErrors['author']}" />
                        </div>
                    </c:if>
                </div>
            </div>

            <div class="row g-3 mb-3">
                <div class="col-md-4">
                    <label for="category" class="form-label small fw-semibold">Category</label>
                    <input type="text" list="categorySuggestions"
                           class="form-control ${not empty requestScope.bookErrors['category'] ? 'is-invalid' : ''}"
                           id="category" name="category"
                           value="<c:out value='${requestScope.bookValues.category}' />"
                           placeholder="e.g. Programming">
                    <datalist id="categorySuggestions">
                        <c:forEach var="cat" items="${requestScope.categories}">
                            <option value="<c:out value='${cat}' />"></option>
                        </c:forEach>
                    </datalist>
                    <c:if test="${not empty requestScope.bookErrors['category']}">
                        <div class="invalid-feedback">
                            <c:out value="${requestScope.bookErrors['category']}" />
                        </div>
                    </c:if>
                </div>

                <div class="col-md-4">
                    <label for="isbn" class="form-label small fw-semibold">ISBN</label>
                    <input type="text"
                           class="form-control ${not empty requestScope.bookErrors['isbn'] ? 'is-invalid' : ''}"
                           id="isbn" name="isbn"
                           value="<c:out value='${requestScope.bookValues.isbn}' />"
                           placeholder="e.g. 978-0201633610">
                    <c:if test="${not empty requestScope.bookErrors['isbn']}">
                        <div class="invalid-feedback">
                            <c:out value="${requestScope.bookErrors['isbn']}" />
                        </div>
                    </c:if>
                </div>

                <div class="col-6 col-md-2">
                    <label for="publicationYear" class="form-label small fw-semibold">Year</label>
                    <input type="number"
                           class="form-control ${not empty requestScope.bookErrors['publicationYear'] ? 'is-invalid' : ''}"
                           id="publicationYear" name="publicationYear"
                           value="<c:out value='${requestScope.bookValues.publicationYear}' />"
                           placeholder="2026">
                    <c:if test="${not empty requestScope.bookErrors['publicationYear']}">
                        <div class="invalid-feedback">
                            <c:out value="${requestScope.bookErrors['publicationYear']}" />
                        </div>
                    </c:if>
                </div>

                <div class="col-6 col-md-2">
                    <label for="totalCopies" class="form-label small fw-semibold">Copies</label>
                    <input type="number"
                           class="form-control ${not empty requestScope.bookErrors['totalCopies'] ? 'is-invalid' : ''}"
                           id="totalCopies" name="totalCopies"
                           value="<c:out value='${not empty requestScope.bookValues.totalCopies ? requestScope.bookValues.totalCopies : 1}' />"
                           min="1" max="100">
                    <c:if test="${not empty requestScope.bookErrors['totalCopies']}">
                        <div class="invalid-feedback">
                            <c:out value="${requestScope.bookErrors['totalCopies']}" />
                        </div>
                    </c:if>
                </div>
            </div>

            <div class="mb-3">
                <label for="description" class="form-label small fw-semibold">Description</label>
                <textarea class="form-control ${not empty requestScope.bookErrors['description'] ? 'is-invalid' : ''}"
                          id="description" name="description" rows="2"
                          placeholder="Brief summary shown on cards and the details page..."><c:out value="${requestScope.bookValues.description}" /></textarea>
                <c:if test="${not empty requestScope.bookErrors['description']}">
                    <div class="invalid-feedback">
                        <c:out value="${requestScope.bookErrors['description']}" />
                    </div>
                </c:if>
            </div>

            <button type="submit" class="btn btn-primary btn-sm">Add Book</button>
        </form>
    </div>
</div>

<div class="card border-0 shadow-sm">
    <div class="card-header bg-white fw-semibold">Current Catalogue</div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0">
            <thead class="table-light small">
                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Author</th>
                    <th>Category</th>
                    <th>Status</th>
                    <th>Copies</th>
                    <th class="text-end">Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="book" items="${requestScope.books}">
                    <tr>
                        <td class="small text-muted">#<c:out value="${book.id}" /></td>
                        <td>
                            <c:url var="bookUrl" value="/app/book">
                                <c:param name="id" value="${book.id}" />
                            </c:url>
                            <a href="${bookUrl}" class="fw-semibold text-decoration-none">
                                <c:out value="${book.title}" />
                            </a>
                        </td>
                        <td class="small"><c:out value="${book.author}" /></td>
                        <td class="small"><c:out value="${book.category}" /></td>
                        <td><bv:statusBadge status="${book.status}" /></td>
                        <td class="small">
                            <c:out value="${book.availableCopies}" /> / <c:out value="${book.totalCopies}" />
                        </td>
                        <td class="text-end">
                            <form action="<c:url value='/app/manage-books/remove' />"
                                  method="post" class="d-inline">
                                <input type="hidden" name="bookId" value="${book.id}">
                                <button type="submit" class="btn btn-sm btn-outline-danger">
                                    Remove
                                </button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp" />
