<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- Entry page forwards visitors straight into the FrontController login route --%>
<jsp:forward page="/app/login">
    <jsp:param name="from" value="welcome" />
</jsp:forward>
