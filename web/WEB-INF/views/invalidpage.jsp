<%-- 
    Document   : invalidpage
    Created on : Dec 18, 2025, 8:11:21 PM
    Author     : zed
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" session="false"%>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null) {
        response.sendRedirect("index");
        return;
    }

    Object validity = request.getAttribute("vldt");
    int vl = 0;
    if (validity != null) vl = (int) validity;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Invalid Action</title>

    <!-- Bootstrap CSS -->
    <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

    <!-- Header -->
    <div id="header" class="bg-dark py-4 mb-5">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-8 d-flex align-items-center text-light">
                    <img src="${pageContext.request.contextPath}/images/logo.jpg"
                         width="60" height="60"
                         class="me-3 rounded"
                         alt="logo">
                    <h3 class="mb-0">Pixel Mart</h3>
                </div>
                <div class="col-md-4 text-end">
                    <a href="index" class="btn btn-light shadow-none">
                        Back to Home
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Message Card -->
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6">

                <div class="card shadow-sm">
                    <div class="card-body text-center py-5">

                        <% if (vl == 0) { %>
                            <h2 class="text-danger mb-3">User Already Exists</h2>
                            <p class="text-muted">
                                An account with this email is already registered.
                            </p>
                        <% } else if (vl == 2) { %>
                            <h2 class="text-warning mb-3">Invalid Credentials</h2>
                            <p class="text-muted">
                                The username or password you entered is incorrect.
                            </p>
                        <% } %>

                        <div class="mt-4">
                            <a href="index" class="btn btn-primary">
                                Go Back to Login
                            </a>
                        </div>

                    </div>
                </div>

            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="${pageContext.request.contextPath}/js/bootstrap.js"></script>
</body>
</html>
