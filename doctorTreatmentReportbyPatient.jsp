<%--  
    Document   : clerkTreatmentReport.jsp 
    Created on : 8 July 2024, 9:10:56 AM 
    Author     : Iqbal 
--%> 
 
<!DOCTYPE html> 
<html> 
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <title>Report of Treatments by Patient IC</title> 
        <%@include file="connectionDB.jsp" %> 
        <%@include file = "header.jsp" %> 
        <%@page import="java.sql.*" %>
        <%@page import="java.text.SimpleDateFormat" %>
        <link rel="stylesheet" type="text/css" href="style.css">
    </head> 
    <body> 
        <form method="GET" action="doctorTreatmentReportbyPatient.jsp" style="max-width: 1000px">
            <h2>Search Treatments by Patient IC</h2>
            <table style="text-align: left;width: 50%">
                <tr>
                    <td>Enter Patient IC :</td>
                    <td><input type="text" id="patientIC" name="patientIC" required></td>
                </tr>
            </table>
            <div style="text-align: center; padding-top: 10px;padding-bottom: 20px">
                <button type="submit">Search</button>
                <input type="button" value="Back" onclick="window.location.href = 'doctorMenu.jsp'">
            </div>
            
            <%
        // Get PatientIC parameter from request
        String patientIC = request.getParameter("patientIC");
        
        if (patientIC != null && !patientIC.isEmpty()) {
            PreparedStatement psCount = null;
            PreparedStatement psTreatments = null;
            ResultSet rsCount = null;
            ResultSet rsTreatments = null;
            
            try {
                // SQL query to count treatments for the given PatientIC
                String querySelectCountTreatment = "SELECT COUNT(*) AS countTreatment FROM Treatment WHERE treatment_PatientIC = ?";
                psCount = connection.prepareStatement(querySelectCountTreatment);
                psCount.setString(1, patientIC);
                rsCount = psCount.executeQuery();
                rsCount.next();
                int countTreatment = rsCount.getInt("countTreatment");
                 
                if (countTreatment == 0) {
                    out.println("<br>Sorry, no treatments found for Patient IC: " + patientIC);
                } else {
                    // SQL query to select treatments for the given PatientIC
                    String querySelectTreatment = "SELECT * FROM Treatment WHERE treatment_PatientIC = ?";
                    psTreatments = connection.prepareStatement(querySelectTreatment);
                    psTreatments.setString(1, patientIC);
                    rsTreatments = psTreatments.executeQuery();

                    out.println("<h2>Treatment Report for Patient IC: " + patientIC + "</h2>");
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
                        int treatmentId = rsTreatments.getInt("treatment_IdTreatment");
                        String treatmentPatientIC = rsTreatments.getString("treatment_PatientIC");
                        String treatmentDate = rsTreatments.getString("treatment_Date");
                        Time treatmentTime = rsTreatments.getTime("treatment_Time");
                        String treatmentIllness = rsTreatments.getString("treatment_Illness");
                        String treatmentEmployeeIC = rsTreatments.getString("treatment_EmployeeIC");
                        String formattedDate = displayFormat.format(dbFormat.parse(treatmentDate));
                        out.println("<tr><td>" + treatmentId + "</td>" +
                                    "<td>" + treatmentPatientIC + "</td>" +
                                    "<td><center>" + formattedDate + "</center></td>" +
                                    "<td><center>" + treatmentTime + "</center></td>" +
                                    "<td><center>" + treatmentIllness + "</center></td>" +
                                    "<td><center>" + treatmentEmployeeIC + "</center></td>" +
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
