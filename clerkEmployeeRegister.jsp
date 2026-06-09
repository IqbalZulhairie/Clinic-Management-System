<%--  
    Document   : clerkEmployeeDeleteProcess.jsp 
    Created on : 7 July 2024, 10:44:52 PM 
    Author     : Iqbal
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="connectionDB.jsp" %>
<%@include file = "header.jsp" %> 
<link rel="stylesheet" type="text/css" href="style.css">
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Delete Process</title>
</head>
<body>
<%
    if(request.getParameter("deleteEmployee") != null) {
        String employee_loginID = request.getParameter("employee_loginID");
        PreparedStatement psDeleteEmployee = null;
        PreparedStatement psDeleteLogin = null;

        try {
            // Start transaction
            connection.setAutoCommit(false);

            // Delete from Employee table
            String deleteEmployeeSQL = "DELETE FROM Employee WHERE employee_loginID = ?";
            psDeleteEmployee = connection.prepareStatement(deleteEmployeeSQL);
            psDeleteEmployee.setString(1, employee_loginID);
            int employeeDeleted = psDeleteEmployee.executeUpdate();

            // Delete from Login table
            String deleteLoginSQL = "DELETE FROM Login WHERE login_loginID = ?";
            psDeleteLogin = connection.prepareStatement(deleteLoginSQL);
            psDeleteLogin.setString(1, employee_loginID);
            int loginDeleted = psDeleteLogin.executeUpdate();

            if (employeeDeleted > 0 && loginDeleted > 0) {
                // Commit transaction
                connection.commit();
                out.println("<script>alert('Employee Deleted Successfully!'); window.location.href='clerkEmployeeDelete.jsp';</script>");
            } else {
                // Rollback transaction if deletion failed
                connection.rollback();
                out.println("<script>alert('Fail To Delete Employee!'); window.location.href='clerkEmployeeDelete.jsp';</script>");
            }
        } catch(SQLException sqlExp) {
            // Rollback transaction in case of error
            if (connection != null) {
                try {
                    connection.rollback();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            out.println("SQL Exception: " + sqlExp);
        } finally {
            // Reset auto-commit to true and close resources
            if (connection != null) {
                try {
                    connection.setAutoCommit(true);
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            if (psDeleteEmployee != null) {
                try {
                    psDeleteEmployee.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            if (psDeleteLogin != null) {
                try {
                    psDeleteLogin.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            if (connection != null) {
                try {
                    connection.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
%>
<br>
</body>
</html>
