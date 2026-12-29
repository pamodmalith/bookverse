<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>BookVerse Test</title>
</head>
<body>
    <h1>BookVerse</h1>
    <ul>
        <c:forEach var="i" begin="1" end="3">
            <li>Book ${i}</li>
        </c:forEach>
    </ul>
</body>
</html>
