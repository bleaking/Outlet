<%-- 
    Document   : admin
    Created on : Dec 18, 2025, 11:37:14 PM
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
        <title>Admin Page</title>

        <!-- Bootstrap CSS -->
        <link href="${pageContext.request.contextPath}/css/bootstrap.min.css" rel="stylesheet">
    </head>

    <body class="bg-light" onload="fetch('cid')" >
        <!-- Header -->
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

<!--                    <div class="col-md-4 text-end">
                        <button type="button" class="btn btn-light shadow-none btn-ghost" data-bs-toggle="modal" data-bs-target="#demomodal">Profile</button>
                    </div>-->

                </div>
            </div>
        </div>
        <!-- start modal-->
<!--        <div class="modal" id="demomodal" >
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header justify-content-center">
                        <img src="${pageContext.request.contextPath}/images/image.png" width="100" height="100" class="rounded me-1" alt="logo">
                        <h3 class="modal-title fw-lighter">Admin</h3>
                        <h3 class="modal-title fw-normal ms-2">profile.</h3>
                    </div>
                    <div class="modal-body">
                        <form action="register" method="POST" class="row justify-content-center">
                            <div class="col-md-8 my-2">
                                <label for="email">Email:</label>
                                <input type="text" class="form-control form-label rounded-0 border-0 border-bottom shadow-none" id="f_name" placeholder="Full Name" name="fname" required/>
                            </div>
                            <div class="col-md-8 my-2">
                                <label for="fname">First Name:</label>
                                <input type="text" class="form-control rounded-0 border-0 border-bottom shadow-none" id="fname" placeholder="First Name" name="fname" required/>
                            </div>
                            <div class="col-md-8 my-2">
                                <label for="lname">Last Name:</label>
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
        </div>-->
        <!-- end modal-->
        <!-- start modal -->
        <div class="modal" id="uploadmodal" >
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header justify-content-center">
                        <img src="${pageContext.request.contextPath}/images/image.png" width="100" height="100" class="rounded me-1" alt="logo">
                        <h3 class="modal-title fw-lighter">Product</h3>
                        <h3 class="modal-title fw-normal ms-2">Upload.</h3>
                    </div>
                        <div class="modal-body" >
                        <form action="uploadProduct" method="POST" class="row justify-content-center">
                            <div class="col-md-8 my-2">
                                <!--<label for="email">Email:</label>-->
                                <input type="text" class="form-control form-label rounded-0 border-0 border-bottom shadow-none" id="p_name" placeholder="Product Name" name="product_name" required/>
                            </div>
                            <div class="dropdown col-md-8 my-2" >
                                <select class="form-select" aria-label="Default select example" id="cid"  >
                                    <option selected>Open this select menu</option>
                                </select>
                            </div>
                            <div class="dropdown col-md-8 my-2">
                                <select class="form-select" aria-label="Default select example" id="sid" onfocus="fetchSub('sid','cid')" >
                                    <option selected>Open this select menu</option>
                                </select>
                            </div> 
                            <div class="col-8 row">
                                <div class="col-12 col-sm-6">
                                    <!--<label for="c_price">Cost Price</label>-->
                                    <input type="text" class=" form-control rounded-0 border-0 border-bottom shadow-none" id="c_price" placeholder="Cost Pice" name="costprice" required/>
                                </div>
                                <div class="col-12 col-sm-6">
                                    <input type="text" class=" form-control rounded-0 border-0 border-bottom shadow-none" id="s_price" placeholder="Selling Price" name="sellingprice" required/>
                                </div>
                            </div>
                            <div class="col-md-8 my-2">
                                <input type="text" class="form-control form-label rounded-0 border-0 border-bottom shadow-none" id="p_brand" placeholder="Product Brand" name="product_brand" required/>
                            </div>
                            <div class="col-md-8 my-2">
                                <input type="text" class="form-control form-label rounded-0 border-0 border-bottom shadow-none" id="quant" placeholder="Quantity" name="quantity" required/>
                            </div>
                            <div class="col-md-8 my-2">
                                <input type="text" class="form-control form-label rounded-0 border-0 border-bottom shadow-none" id="yow" placeholder="Year Of Warranty" name="year_of_warranty" required/>
                            </div>
                            <div class="col-md-8 my-2">
                                <input type="text" class="form-control form-label rounded-0 border-0 border-bottom shadow-none" id="p_dicrp" placeholder="product description" name="product_description" required/>
                            </div>
                            <div class="col-8 row">
                                <div class="col-12 col-sm-3">
                                    <p>dimension</p>
                                </div>
                                <div class="col-12 col-sm-3">
                                    <input type="text" class=" form-control form-label rounded-0 border-0 border-bottom shadow-none" id="l" placeholder="L" name="length" required/>
                                </div>
                                <div class="col-12 col-sm-3">
                                    <input type="text" class=" form-control form-label rounded-0 border-0 border-bottom shadow-none" id="b" placeholder="B" name="breath" required/>
                                </div>
                                <div class="col-12 col-sm-3">
                                    <input type="text" class=" form-control form-label rounded-0 border-0 border-bottom shadow-none" id="w" placeholder="W" name="width" required/>
                                </div>
                            </div>
                            <div class="col-md-8 my-2">
                                <input type="text" class="form-control form-label rounded-0 border-0 border-bottom shadow-none" id="wght" placeholder="weight" name="weight" required/>
                            </div>
                            <div class="row col-md-8 my-4 justify-content-center">
                                <input type="submit" value="Upload" class="btn btn-primary"/>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        <!-- end modal -->
        <!-- Main Content -->
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-10">

                    <div class="card shadow-sm">
                        <div class="card-body text-center py-5">
                            <h2 class="mb-3">Hello Admin 👑</h2>
                            <p class="text-muted mb-4">
                                Welcome to the admin dashboard.
                            </p>

                            <div class="row mt-4">

                                <div class="col-md-4 mb-3">
                                    <div class="border rounded p-4 h-100">
                                        <h5 class="mb-2">Manage Users</h5>
                                        <p class="text-muted small">
                                            View and control user accounts.
                                        </p>
                                    </div>
                                </div>

                                <div class="col-md-4 mb-3">
                                    <div class="border rounded p-4 h-100">
                                        <h5 class="mb-2">Verify Sellers</h5>
                                        <p class="text-muted small">
                                            Approve or reject seller requests.
                                        </p>
                                    </div>
                                </div>

                                <div class="col-md-4 mb-3">
                                    <div class="border rounded p-4 h-100">
                                        <h5 class="mb-2">Reports</h5>
                                        <p class="text-muted small">
                                            View platform statistics.
                                        </p>
                                    </div>
                                </div>

                            </div>
                            <div class="col-md-7 text-end">
                                <button type="button" class="btn btn-dark shadow-none btn-ghost" data-bs-toggle="modal" data-bs-target="#uploadmodal">Upload Product</button>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>

        <script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
        <!-- Bootstrap JS -->
        <script src="${pageContext.request.contextPath}/js/indexpage.js" type="text/javascript"></script>
    </body>
</html>
