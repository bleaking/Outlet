<%-- 
    Document   : unverifiedusers
    Created on : Dec 18, 2025, 11:40:48 PM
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
        <title>Verification Page</title>
    </head>
    <body>
        <%
            Object name=request.getAttribute("name");
            String nm="";
            if(name!=null) nm=name.toString();
            out.println("<h1>Sorry "+nm+" :(</h1>");
            out.println("<h1>You are not verified!</h1>");
        %>
    </body>
</html>
