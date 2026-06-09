<%--
    Document   : logout.jsp
    Created on : 24 Mar 2024, 12:40:12 pm
    Author     : Iqbal
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    </head>
    <body>
        <%
            session.removeAttribute("loginID");
            session.removeAttribute("Name");
            
            //return to login form
            response.sendRedirect("login.jsp");
        %>
    </body>
</html>