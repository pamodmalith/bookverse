<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%-- Shared page footer closing the main container opened in header.jsp --%>
</main>

<footer class="bg-white border-top py-3 mt-auto">
    <div class="container d-flex flex-column flex-sm-row justify-content-between align-items-center gap-2 small text-muted">
        <div>
            <strong class="text-dark"><c:out value="${initParam.libraryName}" /></strong>
            &mdash; <c:out value="${initParam.libraryTagline}" />
        </div>
        <div>
            WCD-II Assessment &middot; Jakarta EE 10 &amp; JSP
        </div>
    </div>
</footer>

<%-- Bootstrap 5 JS bundle loaded once for navbar toggle and interactive components --%>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>
</body>
</html>
