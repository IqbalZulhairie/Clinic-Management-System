<%--  
    Document   : PaymentReport.jsp 
    Created on : 9 July 2024
    Author     : Iqbal 
--%> 

<!DOCTYPE html> 
<html> 
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <title>Payment Report</title> 
        <%@include file="connectionDB.jsp" %>
        <%@include file="header.jsp" %>
        <%@page import="java.sql.*" %>
        <%@page import="java.text.SimpleDateFormat" %>
        <link rel="stylesheet" type="text/css" href="style.css">
    </head> 
    <body> 
        <form method="post" action="pharmacyPaymentReportbyDate.jsp" style="max-width: 1100px">
            <h2>Payment Report</h2>
            <table style="text-align: left; width: 50%">
                <tr>
                    <td>Search by Payment Date :</td>
                    <td><input type="date" id="searchDate" name="searchDate"></td>
                </tr>
            </table>
            <div style="text-align: center; padding-top: 10px; padding-bottom: 20px;">
                <input type="submit" name="search" value="Search">
                <input type="button" value="Back" onclick="window.location.href = 'pharmacyMenu.jsp'">
            </div>

            <%
            if(request.getParameter("search") != null && !request.getParameter("searchDate").isEmpty() )
            {
            PreparedStatement psPaymentReport = null;
            ResultSet rsPaymentReport = null;
            String searchDate = request.getParameter("searchDate");

            try {
                // SQL query to select payment records joined with treatment records filtered by date
                String querySelectPaymentReport = "SELECT t.treatment_IdTreatment, t.treatment_PatientIC, t.treatment_EmployeeIC, " +
                                                  "p.payment_IdPayment, p.payment_Date, p.payment_Time, p.payment_Status, p.payment_TotalPayment " +
                                                  "FROM Treatment t " +
                                                  "JOIN Payment p ON t.treatment_IdTreatment = p.payment_IdTreatment ";
                if (searchDate != null && !searchDate.isEmpty()) {
                    querySelectPaymentReport += "WHERE p.payment_Date = ?";
                }

                psPaymentReport = connection.prepareStatement(querySelectPaymentReport);

                if (searchDate != null && !searchDate.isEmpty()) {
                    psPaymentReport.setDate(1, java.sql.Date.valueOf(searchDate));
                }

                rsPaymentReport = psPaymentReport.executeQuery();

                out.println("<table border=\"1\" align=\"center\" style=\"border-collapse:collapse;\">");
                out.println("<tr>" +
                                "<th>Treatment ID</th>" +
                                "<th>Patient IC</th>" +
                                "<th>Doctor IC</th>" +
                                "<th>Payment ID</th>" +
                                "<th>Payment Date</th>" +
                                "<th>Payment Time</th>" +
                                "<th>Payment Status</th>" +
                                "<th>Total Payment</th>" +
                            "</tr>");
                            
                            // Format the date to dd/MM/yyyy for display
                            SimpleDateFormat dbFormat = new SimpleDateFormat("yyyy-MM-dd");
                            SimpleDateFormat displayFormat = new SimpleDateFormat("dd/MM/yyyy");
                            
                // Display payment and treatment records in the table
                while (rsPaymentReport.next()) {
                    int treatmentId = rsPaymentReport.getInt("treatment_IdTreatment");
                    String patientIC = rsPaymentReport.getString("treatment_PatientIC");
                    String employeeIC = rsPaymentReport.getString("treatment_EmployeeIC");
                    int paymentId = rsPaymentReport.getInt("payment_IdPayment");
                    Time paymentTime = rsPaymentReport.getTime("payment_Time");
                    String paymentStatus = rsPaymentReport.getString("payment_Status");
                    double totalPayment = rsPaymentReport.getDouble("payment_TotalPayment");
                    
                    String paymentDate = rsPaymentReport.getString("payment_Date");
                    String pDate = displayFormat.format(dbFormat.parse(paymentDate));
                    
                    out.println("<tr><td>" + treatmentId + "</td>" +
                                "<td><center>" + patientIC + "</center></td>" +
                                "<td><center>" + employeeIC + "</center></td>" +
                                "<td><center>" + paymentId + "</center></td>" +
                                "<td><center>" + pDate + "</center></td>" +
                                "<td><center>" + paymentTime + "</center></td>" +
                                "<td><center>" + paymentStatus + "</center></td>" +
                                "<td><center>RM " + totalPayment + "</center></td>" +
                                "</tr>");
                }
                out.println("</table>");
            } catch (SQLException sqlExp) {
                request.setAttribute("error", sqlExp);
                out.println(sqlExp);
            } finally {
                if (rsPaymentReport != null) {
                    try { rsPaymentReport.close(); } catch (SQLException e) { out.println(e); }
                }
                if (psPaymentReport != null) {
                    try { psPaymentReport.close(); } catch (SQLException e) { out.println(e); }
                }
                if (connection != null) {
                    try { connection.close(); } catch (SQLException e) { out.println(e); }
                }
            }
            }
        
        
            %>
        </form>
    </body> 
</html>
