<%-- 
    Document   : registered
    Created on : Dec 18, 2025, 2:55:52 PM
    Author     : zed
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" session="false"%>
<%
    HttpSession sess=request.getSession(false);
    if(sess==null) {
        response.sendRedirect("index");
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <title>Registration Successful</title>
    </head>
    <body class="bg-light d-flex justify-content-center align-items-center vh-100">

        <div class="card shadow text-center p-4" style="max-width: 420px;">
            <div class="card-body">
                <h2 class="text-success mb-3">Registration Successful</h2>
                <p class="text-muted mb-4">
                    Your account has been created successfully.
                </p>

                <!-- Button link to index.jsp -->
                <a href="index" class="btn btn-primary">
                    Login
                </a>
            </div>
        </div>
        <script src="${pageContext.request.contextPath}/js/bootstrap.js" type="text/javascript"></script>
    </body>
</html>
