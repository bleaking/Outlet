<%-- 
    Document   : sellerLogin
    Created on : Dec 31, 2025, 2:27:23 PM
    Author     : october
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    HttpSession sess=request.getSession(false);
    if(sess==null){
        response.sendRedirect("index");
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet">
        <title>Seller Login</title>
    </head>
    <body class="bg-dark">
        <div>
            <div id="header" class="bg-light py-4 mb-5">
                <div class="container">
                    <div class="row align-items-center">
                        <!-- Logo + Title -->
                        <div class="col-md-8 d-flex align-items-center text-dark">
                            <img src="${pageContext.request.contextPath}/images/image.png" width="60" height="60" class="me-3 rounded" alt="logo">
                            <h3 class="mb-0">Outlet</h3>
                        </div>
                    </div>
                </div>
            </div>
            <!-- End of header-->
            
            <div class="container my-5">
                <div class="row justify-content-center">
                    <div class="col-md-4">

                        <div class="card shadow-sm">
                            <div class="card-body py-5 rounded-circle">

                                <div class="h2 text-center my-2 fw-normal">Welcome Back</div>
                                <div class="h6 text-center fw-light text-secondary my-2">
                                    Login to Seller account
                                </div>

                                <form action="SLM" method="POST" class="row justify-content-center">
                                    <div class="col-md-8 my-2">
                                        <input type="email"
                                               class="form-control rounded-0 border-0 border-bottom shadow-none"
                                               placeholder="Email"
                                               name="emailin"
                                               id="eid"
                                               required>
                                        <span id="sid"></span>
                                    </div>

                                    <div class="col-md-8 my-2">
                                        <input type="password"
                                               class="form-control rounded-0 border-0 border-bottom shadow-none"
                                               placeholder="Password"
                                               name="passin"
                                               required>
                                    </div>

                                    <div class="row col-md-8 my-2 justify-content-center">
                                        <input type="submit"
                                               value="Sign In"
                                               class="btn btn-primary my-3">
                                    </div>
                                </form>

                            </div>
                        </div>

                    </div>
                </div>
            </div>  
        </div>
        <script src="${pageContext.request.contextPath}/js/indexpage.js" type="text/javascript"></script>
        <script src="${pageContext.request.contextPath}/js/bootstrap.js" type="text/javascript"></script>
    </body>
</html>
