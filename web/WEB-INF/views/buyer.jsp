<%-- 
    Document   : buyer
    Created on : Dec 18, 2025, 11:39:17 PM
    Author     : zed
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" session="false"%>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null) {
        response.sendRedirect("index");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Buyer Page</title>

    <!-- Bootstrap CSS -->
    <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

    <!-- Header -->
    <div id="header" class="bg-dark py-4 mb-5">
        <div class="container">
            <div class="row align-items-center">

                <!-- Logo + Title -->
                <div class="col-md-8 d-flex align-items-center text-light">
                    <img src="${pageContext.request.contextPath}/images/logo.jpg"
                         width="60" height="60"
                         class="me-3 rounded"
                         alt="logo">
                    <h3 class="mb-0">Pixel Mart</h3>
                </div>

                <!-- Logout Button -->
                <div class="col-md-4 text-end">
                    <a href="index" class="btn btn-light shadow-none">
                        Logout
                    </a>
                </div>

            </div>
        </div>
    </div>

    <!-- Main Content -->
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-8">

                <div class="card shadow-sm">
                    <div class="card-body text-center">
                        <h2 class="mb-3">Welcome, Buyer 👋</h2>
                        <p class="text-muted">
                            You have successfully logged in.
                        </p>

                        <hr>

                        <div class="row mt-4">
                            
                            <div class="col-md-4 mb-3">
                                <a role="button" href="prd" class="btn rounded p-3 " >Browse Products</a> 
                            </div>
                            
                            <div class="col-md-4 mb-3">
                                <div class="border rounded p-3">
                                    <h6>My Orders</h6>
                                </div>
                            </div>
                            <div class="col-md-4 mb-3">
                                <div class="border rounded p-3">
                                    <h6>Profile</h6>
                                </div>
                            </div>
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
