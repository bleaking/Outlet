<%-- 
    Document   : index
    Created on : Dec 16, 2025, 2:25:03 PM
    Author     : zed
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" session="false"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Outlet Store</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
    </head>
    <body class="bg-dark">

        <style>
            .btn-ghost {
                background-color: transparent;
                border: 2px solid #212529;
                color: #212529;
            }

            .btn-ghost:hover {
                background-color: #212529;
                color: white;
            }
        </style>

        <div>
            <div id="header" class="bg-light py-4 mb-5">
                <div class="container">
                    <div class="row align-items-center">
                        <!-- Logo + Title -->
                        <div class="col-md-8 d-flex align-items-center text-dark">
                            <img src="${pageContext.request.contextPath}/images/image.png" width="60" height="60" class="me-3 rounded" alt="logo">
                            <h3 class="mb-0">Outlet</h3>
                        </div>
                        <!-- Sign Up Button -->
                        <div class="col-md-4 text-end">
                            <button type="button" class="btn btn-light shadow-none btn-ghost" data-bs-toggle="modal" data-bs-target="#demomodal">Sign Up</button>
                        </div>
                    </div>
                </div>
            </div>
            <!-- End of header-->

            <!-- Start of Modal -->
            <div class="modal" id="demomodal">
                <div class="modal-dialog modal-dialog-centered">
                    <div class="modal-content">
                        <div class="modal-header justify-content-center">
                            <img src="${pageContext.request.contextPath}/images/image.png" width="100" height="100" class="rounded me-1" alt="logo">
                            <h3 class="modal-title fw-lighter">Sign up to</h3>
                            <h3 class="modal-title fw-normal ms-2">Outlet</h3>
                        </div>
                        <div class="modal-body">
                            <form action="register" method="POST" class="row justify-content-center">
                                <div class="col-md-8 my-2">
                                    <!--<label for="email">Email:</label>-->
                                    <input type="email" class="form-control form-label rounded-0 border-0 border-bottom shadow-none" id="email" onblur="asynData('eid');" placeholder="Email" name="emailup" required/>
                                </div>
                                <div class="col-md-8 my-2">
                                    <!--<label for="password">Password:</label>-->
                                    <input type="password" class="form-control form-label rounded-0 border-0 border-bottom shadow-none" id="password" placeholder="Password" name="passup" required/>
                                </div>
                                <div class="col-md-8 my-2">
                                    <!--<label for="fname">First Name:</label>-->
                                    <input type="text" class="form-control rounded-0 border-0 border-bottom shadow-none" id="fname" placeholder="First Name" name="fname" required/>
                                </div>
                                <div class="col-md-8 my-2">
                                    <!--<label for="lname">Last Name:</label>-->
                                    <input type="text" class="form-control form-label rounded-0 border-0 border-bottom shadow-none" id="lname" placeholder="Last Name" name="lname" required/>
                                </div>
                                <div class="col-md-8 my-2 text-secondary">
                                    Gender:
                                    <div class="form-check form-check-inline col-md-3 ms-2">
                                        <input class="form-check-input" type="radio" name="gender" id="gdr" value="1" required>
                                        <label class="form-check-label" for="gdr">Male</label>
                                    </div>
                                    <div class="form-check form-check-inline col-md-3">
                                        <input class="form-check-input" type="radio" name="gender" id="gdr2" value="2">
                                        <label class="form-check-label" for="gdr2">Female</label>
                                    </div>
                                </div>
                                <div class="row col-md-8 my-4 justify-content-center">
                                    <input type="submit" value="Sign Up" class="btn btn-primary"/>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
            <!-- End of Modal -->

            <div class="container my-5">
                <div class="row justify-content-center">
                    <div class="col-md-4">

                        <div class="card shadow-sm">
                            <div class="card-body py-5 rounded-circle">

                                <div class="h2 text-center my-2 fw-normal">Welcome Back</div>
                                <div class="h6 text-center fw-light text-secondary my-2">
                                    Sign in to continue to your account
                                </div>

                                <form action="signin" method="POST" class="row justify-content-center">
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
                                        <span><a href="sellerlogin">seller Login</a></span>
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