<%-- 
    Document   : connectionDB
    Created on : 27 Mac, 2024, 12:44:47 AM
    Author     : IQBAL
--%>

<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    </head>
    <body>
        <% 
            Connection connection=null;
            try{
                //declaration and connection to database MySQL
                Class.forName("com.mysql.jdbc.Driver").newInstance();
                String url = "jdbc:mysql://localhost/sql_zulhairie_un";
                String username ="sql_zulhairie_un";
                String passwordMySQL ="MxkaTzYkeAGFsEK4";
                connection = DriverManager.getConnection(url,username,passwordMySQL);
            }
            catch (Exception e){
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                out.println(e.getMessage());
            }
          
     %>
    </body>
</html>
