<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%-- Shared page header and navigation bar included by every view via jsp:include --%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        <c:choose>
            <c:when test="${not empty param.pageTitle}">
                <c:out value="${param.pageTitle}" /> | <c:out value="${initParam.libraryName}" />
            </c:when>
            <c:otherwise>
                <c:out value="${initParam.libraryName}" />
            </c:otherwise>
        </c:choose>
    </title>
    <%-- Bootstrap 5 CSS loaded once for the whole application --%>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet"
          integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
          crossorigin="anonymous">
    <style>
        .bv-navbar {
            background-color: #1e293b;
        }
        .bv-brand-dot {
            display: inline-block;
            width: 0.6rem;
            height: 0.6rem;
            border-radius: 50%;
            background-color: #38bdf8;
            margin-right: 0.45rem;
        }
    </style>
</head>
<body class="d-flex flex-column min-vh-100 bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bv-navbar shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-semibold" href="<c:url value='/app/home' />">
            <span class="bv-brand-dot" aria-hidden="true"></span><c:out value="${initParam.libraryName}" />
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#mainNavbar" aria-controls="mainNavbar"
                aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="mainNavbar">
            <c:choose>
                <c:when test="${not empty sessionScope.currentUser}">
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                        <li class="nav-item">
                            <a class="nav-link ${param.activePage == 'home' ? 'active' : ''}"
                               href="<c:url value='/app/home' />">Home</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link ${param.activePage == 'catalogue' ? 'active' : ''}"
                               href="<c:url value='/app/catalogue' />">Catalogue</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link ${param.activePage == 'reservations' ? 'active' : ''}"
                               href="<c:url value='/app/reservations' />">Reservations</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link ${param.activePage == 'history' ? 'active' : ''}"
                               href="<c:url value='/app/history' />">History</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link ${param.activePage == 'announcements' ? 'active' : ''}"
                               href="<c:url value='/app/announcements' />">Announcements</a>
                        </li>
                        <c:if test="${sessionScope.currentUser.role == 'LIBRARIAN'}">
                            <li class="nav-item">
                                <a class="nav-link ${param.activePage == 'manageBooks' ? 'active' : ''}"
                                   href="<c:url value='/app/manage-books' />">Manage Books</a>
                            </li>
                        </c:if>
                        <li class="nav-item">
                            <a class="nav-link ${param.activePage == 'requestInfo' ? 'active' : ''}"
                               href="<c:url value='/app/request-info' />">Request Info</a>
                        </li>
                    </ul>

                    <div class="d-flex align-items-center gap-2">
                        <span class="navbar-text text-light small">
                            <c:out value="${sessionScope.currentUser.fullName}" />
                        </span>
                        <span class="badge bg-info text-dark">
                            <c:out value="${sessionScope.currentUser.role}" />
                        </span>
                        <a class="btn btn-outline-light btn-sm"
                           href="<c:url value='/app/logout' />">Logout</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                        <li class="nav-item">
                            <a class="nav-link ${param.activePage == 'login' ? 'active' : ''}"
                               href="<c:url value='/app/login' />">Login</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link ${param.activePage == 'register' ? 'active' : ''}"
                               href="<c:url value='/app/register' />">Register</a>
                        </li>
                    </ul>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</nav>

<main class="container py-4 flex-grow-1">
