<%-- 
    Document   : products
    Created on : Jan 24, 2026, 2:47:30 PM
    Author     : october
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
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Products</title>
        <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <div id="header" class="bg-dark py-4 mb-5">
            <div class="container">
                <div class="row align-items-center">

                    <!-- Logo + Title -->
                    <div class="col-md-8 d-flex align-items-center text-light">
                        <img src="${pageContext.request.contextPath}/images/image.png"
                             width="60" height="60"
                             class="me-3 rounded"
                             alt="logo">
                        <h3 class="mb-0">Outlet</h3>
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
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-12 border">  
                    <span>
                        <div class="card" style="width: 18rem;">
                        <img src="../images/image.png" class="card-img-top" alt="image">
                        <div class="card-body">
                            <h5 class="card-title">Card title</h5>
                            <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                            <a href="#" class="btn btn-primary">Go somewhere</a>
                        </div>
                    </div>
                    </span>
                    <div class="card" style="width: 18rem;">
                        <img src="../images/image.png" class="card-img-top" alt="image">
                        <div class="card-body">
                            <h5 class="card-title">Card title</h5>
                            <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                            <a href="#" class="btn btn-primary">Go somewhere</a>
                        </div>
                    </div>
                </div>
                
            </div>
        </div>

        <!-- Bootstrap JS -->
        
    </body>
</html>
