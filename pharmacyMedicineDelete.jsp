<%--  
    Document   : pharmacyMedicineDelete.jsp 
    Created on : 8 July 2024, 10:15:52 AM 
    Author     : Iqbal
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="connectionDB.jsp" %>
<%@include file="header.jsp" %>
<link rel="stylesheet" type="text/css" href="style.css">
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Medicine</title>
    </head>
    <body>
        
        <form name="SearchForm" action="pharmacyMedicineDelete.jsp" method="post">
            <h2>Delete Medicine</h2>
            <table>
                <tr>
                    <td>Medication Code :</td>
                    <td><input type="text" name="code" size="20"></td>
                </tr>
            </table>
            <div style="text-align: center">
                <input type="submit" name="searchMedicine" value="Search">
                <input type="reset" name="reset" value="Reset">
                <input type="button" value="Back" onclick="window.location.href = 'pharmacyMenu.jsp'">
            </div>
        </form>

        <%
            if(request.getParameter("searchMedicine") != null) {
                String code = request.getParameter("code");
                String searchMedicineSQL = "SELECT * FROM Medication WHERE medication_Code = ?";
        
                try {
                    PreparedStatement psSearch = connection.prepareStatement(searchMedicineSQL);
                    psSearch.setString(1, code);
                    ResultSet rs = psSearch.executeQuery();

                    if(rs.next()) {
        %>

        <form name="medicationDeleteForm" action="pharmacyMedicationDeleteProcess.jsp" method="post">
            <h2>Medicine Information</h2>
            <table>
                <tr>
                    <td>Medication Name:</td>
                    <td><%= rs.getString("medication_Name") %></td>
                </tr>
                <tr>
                    <td>Medication Code:</td>
                    <td><%= rs.getString("medication_Code") %></td>
                </tr>
                <tr>
                    <td>Medication Category: </td>
                    <td><%= rs.getString("medication_Category") %></td>
                </tr>
                <tr>
                    <td>Medication Quantity:</td>
                    <td><%=rs.getInt("medication_Quantity")%></td>
                </tr>
            </table>
            <div style="text-align: center">
                <input type="hidden" name="code" value="<%= code %>">
                <input type="submit" name="deleteMedicine" value="Delete Medicine" 
                           onclick="if (confirm('Are you sure you want to delete this ?'))
                                {
                                    form.action = 'pharmacyMedicationDeleteProcess.jsp';
                                } else {
                                    return false;
                                }">
            </div>
        </form>
        <%
                    } else {
                        out.println("<script>alert('Medicine not found');</script>");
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