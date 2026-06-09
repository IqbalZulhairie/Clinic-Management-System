<%--  
    Document   : pharmacyTreatmentPaymentUpdate.jsp 
    Created on : 9 July 2024, 12:43:10 AM 
    Author     : Iqbal
--%> 
<%@page import="java.sql.PreparedStatement"%> 
<%@page import="java.sql.ResultSet"%> 
<%@page import="java.sql.SQLException"%> 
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
        <title>Update Payment Status</title> 
    </head> 
    <body>
        <form name="updateForm" action="pharmacyTreatmentPaymentUpdate.jsp" method="post" style="max-width: 800px">
            <h2>Payment Details</h2>
            <%  
                String Id= request.getParameter("Id");
                String status = request.getParameter("status");
            
                PreparedStatement psPaymentUpdate = null;
                ResultSet rsPayment = null;

                try {
                    // Update payment status
                    String updatePaymentStatusQuery = "UPDATE Payment SET payment_Status = ? WHERE payment_IdPayment = ?";
                    psPaymentUpdate = connection.prepareStatement(updatePaymentStatusQuery);
                    psPaymentUpdate.setString(1, status);
                    psPaymentUpdate.setString(2, Id);
                
                    int rowsUpdated = psPaymentUpdate.executeUpdate();

                    if (rowsUpdated > 0) {
                        // Retrieve updated payment data
                        String selectPayment = "SELECT * FROM Payment WHERE payment_IdPayment = ?";
                        PreparedStatement psSelectPayment = connection.prepareStatement(selectPayment);
                        psSelectPayment.setString(1, Id);
                        rsPayment = psSelectPayment.executeQuery();

                        if (rsPayment.next()) {
                            // Format the date to dd/MM/yyyy for display
                            SimpleDateFormat dbFormat = new SimpleDateFormat("yyyy-MM-dd");
                            SimpleDateFormat displayFormat = new SimpleDateFormat("dd/MM/yyyy");
                            String paymentDate = rsPayment.getString("payment_Date");
                            String pDate = displayFormat.format(dbFormat.parse(paymentDate));
            %>
            <table border="1" style="width: 100%; border-collapse: collapse;">
                <tr>
                    <th>Payment ID</th>
                    <th>Payment Date</th>
                    <th>Payment Time</th>
                    <th>Total Payment (RM)</th>
                    <th>Updated Payment Status</th>
                </tr>
                <tr>
                    <td><%= rsPayment.getInt("payment_IdPayment") %></td>
                    <td><%= pDate %></td>
                    <td><%= rsPayment.getString("payment_Time") %></td>
                    <td><%= rsPayment.getDouble("payment_TotalPayment") %></td>
                    <td><%= rsPayment.getString("payment_Status") %></td>
                </tr>
            </table>
            <%
                        }
                    } else {
                        out.println("<br>Failed to update payment status.");
                    }
                } catch (SQLException sqlExp) { 
                    request.setAttribute("error", sqlExp); 
                    out.println(sqlExp); 
                } finally { 
                    try {
                        if (rsPayment != null) rsPayment.close();
                        if (psPaymentUpdate != null) psPaymentUpdate.close();
                        if (connection != null) connection.close();
                    } catch (SQLException e) {
                        out.println(e);
                    }
                } 
            %> 
            <div style="text-align: center; padding-top: 10px; padding-bottom: 20px;">
                <input type="button" value="Back to Payment Search" onclick="window.location.href = 'pharmacyTreatmentPayment.jsp'">
            </div>
        </form> 
    </body> 
</html>
