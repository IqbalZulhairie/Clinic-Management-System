<%--  
    Document   : clerkEmployeeDelete.jsp 
    Created on : 7 July 2024, 10:15:52 AM 
    Author     : Iqbal
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="connectionDB.jsp" %>
<%@include file = "header.jsp" %>
<%@page import="java.sql.*" %>
<%@page import="java.text.SimpleDateFormat" %>
<link rel="stylesheet" type="text/css" href="style.css">
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Employee</title>
    </head>
    <body>

        <form name="employeeSearchForm" action="clerkEmployeeDelete.jsp" method="post">
            <h2>Delete Employee</h2>
            <table>
                <tr>
                    <td>Employee Login ID :</td>
                    <td><input type="text" name="employee_loginID" size="20"></td>
                </tr>
            </table>
            <div class="button" style="text-align: center">
                <input type="submit" name="searchEmployee" value="Search">
                <input type="reset" name="reset" value="Reset">
                <input type="button" value="Back" onclick="window.location.href = 'clerkMenu.jsp'">
            </div>
        </form>

        <%
            if(request.getParameter("searchEmployee") != null) {
                String employee_loginID = request.getParameter("employee_loginID");
                String searchEmployeeSQL = "SELECT * FROM Employee WHERE employee_loginID = ?";
        
                try {
                    PreparedStatement psSearchEmployee = connection.prepareStatement(searchEmployeeSQL);
                    psSearchEmployee.setString(1, employee_loginID);
                    ResultSet rs = psSearchEmployee.executeQuery();

                    if(rs.next()) {
                        String positionText;
                        String position =rs.getString("employee_Position");
                    switch (position) {
                        case "D":
                            positionText = "Doctor";
                            break;
                        case "P":
                            positionText = "Pharmacy";
                            break;
                        default:
                            positionText = "Unknown";
                            break;
                    }
                    // Format the date to dd/MM/yyyy for display
                    String date =rs.getString("employee_DateOfBirth");
                    SimpleDateFormat dbFormat = new SimpleDateFormat("yyyy-MM-dd");
                    SimpleDateFormat displayFormat = new SimpleDateFormat("dd/MM/yyyy");
                    String formattedDate = displayFormat.format(dbFormat.parse(date));
        %>

        <form name="employeeDeleteForm" action="clerkEmployeeDeleteProcess.jsp" method="post">
            <h2>Employee Information</h2>
            <table>
                <tr>
                    <td>Employee IC:</td>
                    <td><%= rs.getString("employee_IC") %></td>
                </tr>
                <tr>
                    <td>Employee Name:</td>
                    <td><%= rs.getString("employee_Name") %></td>
                </tr>
                <tr>
                    <td>Employee Gender:</td>
                    <td><%= rs.getString("employee_Gender") %></td>
                </tr>
                <tr>
                    <td>Phone Number:</td>
                    <td><%= rs.getString("employee_PhoneNumber") %></td>
                </tr>
                <tr>
                    <td>Date of Birth:</td>
                    <td><%= formattedDate %></td>
                </tr>
                <tr>
                    <td>Address:</td>
                    <td><%= rs.getString("employee_Address") %></td>
                </tr>
                <tr>
                    <td>Position:</td>
                    <td><%= positionText %></td>
                </tr>
            </table>
            <div style="text-align: center">
                <input type="hidden" name="employee_loginID" value="<%= employee_loginID %>">
                <input type="submit" name="deleteEmployee" value="Delete Employee" 
                       onclick="if (confirm('Are you sure you want to delete this?'))
                                       {
                                           form.action = 'clerkEmployeeDeleteProcess.jsp';
                                       } else {
                                           return false;
                                       }">
            </div>
        </form>
        <%
                    } else {
                        out.println("<script>alert('Employee not found');</script>");
                    }
                } catch(SQLException sqlExp) {
                    out.println("SQL Exception: " + sqlExp);
                } finally {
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
    </body>
</html>