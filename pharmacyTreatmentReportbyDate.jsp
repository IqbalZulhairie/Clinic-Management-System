<%--  
    Document   : pharmacyTreatmentReportbyDate.jsp 
    Created on : 8 July 2024, 2:10:56 PM 
    Author     : Iqbal 
--%> 

<!DOCTYPE html> 
<html> 
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <title>List Of Treatments</title> 
        <%@include file="connectionDB.jsp" %> 
        <%@include file = "header.jsp" %> 
        <%@page import="java.sql.*" %>
        <%@page import="java.text.SimpleDateFormat" %>
        <link rel="stylesheet" type="text/css" href="style.css">
    </head> 
    <body> 
        <form method="GET" action="pharmacyTreatmentReportbyDate.jsp" style="max-width: 1000px">
            <h2>Search Treatment Date</h2>
            <table style="text-align: left;width: 50%">
                <tr>
                    <td>Date :</td>
                    <td><input type="date" id="date" name="date" required></td>
                </tr>
            </table>
            <div style="text-align: center; padding-top: 10px;padding-bottom: 20px">
                <button type="submit">Search</button>
                <input type="button" value="Back" onclick="window.location.href = 'pharmacyMenu.jsp'">
            </div>

            <%
        // Get date parameter from request
        String date = request.getParameter("date");
        
        if (date != null) {
            PreparedStatement psCount = null;
            PreparedStatement psTreatments = null;
            ResultSet rsCount = null;
            ResultSet rsTreatments = null;
            
            try {
                // SQL query to count treatments within the date
                String querySelectCountTreatment = "SELECT COUNT(*) AS countTreatment FROM Treatment WHERE treatment_Date = ?";
                psCount = connection.prepareStatement(querySelectCountTreatment);
                psCount.setString(1, date);
                rsCount = psCount.executeQuery();
                rsCount.next();
                int countTreatment = rsCount.getInt("countTreatment");
                 
                if (countTreatment == 0) {
                    out.println("<br>Sorry, no treatments found on the given date.");
                } else {
                    // SQL query to select treatments within the date
                    String querySelectTreatment = "SELECT * FROM Treatment WHERE treatment_Date = ?";
                    psTreatments = connection.prepareStatement(querySelectTreatment);
                    psTreatments.setString(1, date);
                    rsTreatments = psTreatments.executeQuery();

                    out.println("<h2>List of Treatments</h2>");
                    out.println("<table border=\"1\" align=\"center\" style=\"border-collapse:collapse;\">");
                    out.println("<tr>" +
                                    "<th>Id Treatment</th>" +
                                    "<th>Patient IC</th>" +
                                    "<th>Date</th>" +
                                    "<th>Time</th>" +
                                    "<th>Illness</th>" +
                                    "<th>Employee IC</th>" +
                                "</tr>");
                    // Format the date to dd/MM/yyyy for display
                    SimpleDateFormat dbFormat = new SimpleDateFormat("yyyy-MM-dd");
                    SimpleDateFormat displayFormat = new SimpleDateFormat("dd/MM/yyyy");
                    // Display treatment records in the table
                    while (rsTreatments.next()) {
                        int idTreatment = rsTreatments.getInt("treatment_IdTreatment");
                        String patientIC = rsTreatments.getString("treatment_PatientIC");
                        String treatmentDate = rsTreatments.getString("treatment_Date");
                        String treatmentTime = rsTreatments.getString("treatment_Time");
                        String illness = rsTreatments.getString("treatment_Illness");
                        String employeeIC = rsTreatments.getString("treatment_EmployeeIC");
                        String formattedDate = displayFormat.format(dbFormat.parse(treatmentDate));
                        out.println("<tr><td>" + idTreatment + "</td>" +
                                    "<td>" + patientIC + "</td>" +
                                    "<td><center>" + formattedDate + "</center></td>" +
                                    "<td><center>" + treatmentTime + "</center></td>" +
                                    "<td><center>" + illness + "</center></td>" +
                                    "<td><center>" + employeeIC + "</center></td>" +
                                    "</tr>");
                    }
                    out.println("</table>");
                }
            } catch (SQLException sqlExp) {
                request.setAttribute("error", sqlExp);
                out.println(sqlExp);
            } finally {
                if (rsCount != null) {
                    try { rsCount.close(); } catch (SQLException e) { out.println(e); }
                }
                if (rsTreatments != null) {
                    try { rsTreatments.close(); } catch (SQLException e) { out.println(e); }
                }
                if (psCount != null) {
                    try { psCount.close(); } catch (SQLException e) { out.println(e); }
                }
                if (psTreatments != null) {
                    try { psTreatments.close(); } catch (SQLException e) { out.println(e); }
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
