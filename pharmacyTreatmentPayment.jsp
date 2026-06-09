<%--  
    Document   : pharmacyTreatmentPayment.jsp 
    Created on : 7 July 2024, 6:15:56 AM 
    Author     : Iqbal
--%> 
<%@page contentType="text/html" pageEncoding="UTF-8"%> 
<%@include file="connectionDB.jsp" %> 
<%@include file="header.jsp" %>
<%@page import="java.sql.*" %>
<%@page import="java.text.SimpleDateFormat" %>
<link rel="stylesheet" type="text/css" href="style.css">
<!DOCTYPE html> 
<html> 
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <title>Treatment Payment</title> 
    </head> 
    <body>
        <form name="searchForm" action="pharmacyTreatmentPayment.jsp" method="post" > 
            <h2>Treatment Payment</h2>
            <table style="text-align: left;">
                <tr>
                    <td>Enter Treatment ID :</td>
                    <td><input type="text" name="treatmentID" value="" required></td>
                </tr>
            </table>
            <div style="text-align: center; padding-top: 10px; padding-bottom: 20px;">
                <input type="submit" name="search" value="Search">
                <input type="button" value="Back" onclick="window.location.href = 'pharmacyMenu.jsp'">
            </div>
        </form> 

        <%  
            if (request.getParameter("search") != null && !(request.getParameter("treatmentID").equals(""))) {
                String treatmentID = request.getParameter("treatmentID");
                PreparedStatement psTreatment = null;
                PreparedStatement psPayment = null;
                ResultSet rsTreatment = null;
                ResultSet rsPayment = null;

                try { 
                    String selectTreatment = "SELECT * FROM Treatment WHERE treatment_IdTreatment = ?";
                    psTreatment = connection.prepareStatement(selectTreatment);
                    psTreatment.setString(1, treatmentID);
                    rsTreatment = psTreatment.executeQuery();

                    if (rsTreatment.next()) {
                        String selectPayment = "SELECT * FROM Payment WHERE payment_IdTreatment = ?";
                        psPayment = connection.prepareStatement(selectPayment);
                        psPayment.setString(1, treatmentID);
                        rsPayment = psPayment.executeQuery();
                        // Format the date to dd/MM/yyyy for display
                        SimpleDateFormat dbFormat = new SimpleDateFormat("yyyy-MM-dd");
                        SimpleDateFormat displayFormat = new SimpleDateFormat("dd/MM/yyyy");
                        String treatmentDate = rsTreatment.getString("treatment_Date");
                        String tDate = displayFormat.format(dbFormat.parse(treatmentDate));
                        
        %>
        <form name="updateForm" action="pharmacyTreatmentPaymentUpdate.jsp" method="post" onsubmit="return validate()" style="max-width: 800px">
            <h2>Treatment Information</h2>
            <table border="1" style="width: 100%; border-collapse: collapse;">
                <tr>
                    <th>Treatment ID</th>
                    <th>Patient IC</th>
                    <th>Treatment Date</th>
                    <th>Treatment Time</th>
                    <th>Treatment Illness</th>
                    <th>Employee IC</th>
                </tr>
                <tr>
                    <td><%= rsTreatment.getString("treatment_IdTreatment") %></td>
                    <td><%= rsTreatment.getString("treatment_PatientIC") %></td>
                    <td><%= tDate %></td>
                    <td><%= rsTreatment.getString("treatment_Time") %></td>
                    <td><%= rsTreatment.getString("treatment_Illness") %></td>
                    <td><%= rsTreatment.getString("treatment_EmployeeIC") %></td>
                </tr>
            </table>

            <h2>Payment Information</h2>
            <% if (rsPayment.next()) { 
                String paymentDate = rsPayment.getString("payment_Date");
                String pDate = displayFormat.format(dbFormat.parse(treatmentDate));
            %>
            <input type="hidden" name="Id" value="<%= rsPayment.getInt("payment_IdPayment") %>">
            <table border="1" style="width: 100%; border-collapse: collapse;">
                <tr>
                    <th>Payment ID</th>
                    <th>Payment Date</th>
                    <th>Payment Time</th>
                    <th>Total Payment (RM)</th>
                    <th>Payment Status</th>
                </tr>
                <tr>
                    <td><%= rsPayment.getInt("payment_IdPayment") %></td>
                    <td><%= pDate %></td>
                    <td><%= rsPayment.getString("payment_Time") %></td>
                    <td><%= rsPayment.getDouble("payment_TotalPayment") %></td>
                    <td>
                        <select name="status">
                            <option value="<%= rsPayment.getString("payment_Status") %>"><%= rsPayment.getString("payment_Status") %></option>
                            <option value="In Progress">In Progress</option>
                            <option value="Complete">Complete</option>
                        </select>
                    </td>
                </tr>
            </table>
            <% } else { %>
            <p>No payment record found.</p>
            <% } %>
            <div style="text-align: center; padding-top: 10px;">
                <input type="submit" name="submit" value="Update Payment Status">
            </div>
        </form>
        <%
                    } else {
                        out.println("<script>alert('Treatment ID not found');</script>");
                    }
                } catch (SQLException sqlExp) { 
                    request.setAttribute("error", sqlExp); 
                    out.println(sqlExp); 
                } finally { 
                    try {
                        if (rsTreatment != null) rsTreatment.close();
                        if (rsPayment != null) rsPayment.close();
                        if (psTreatment != null) psTreatment.close();
                        if (psPayment != null) psPayment.close();
                        if (connection != null) connection.close();
                    } catch (SQLException e) {
                        out.println(e);
                    }
                } 
            }
        %> 
    </body> 
</html>
