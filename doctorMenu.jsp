<%--  
    Document   : doctorDispenseReportbyPatient.jsp 
    Created on : 8 July 2024, 9:10:56 AM 
    Author     : Iqbal 
--%> 

<!DOCTYPE html> 
<html> 
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <title>Report of Dispensed Medications by Patient IC</title> 
    </head> 
    <body> 
        <%@include file="connectionDB.jsp" %> 
        <%@include file = "header.jsp" %> 
        <link rel="stylesheet" type="text/css" href="style.css">
        
        <form method="GET" action="doctorDispenseReportbyPatient.jsp" style="max-width: 800px">
            <h2>Search Dispensed Medications by Patient IC</h2>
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
            PreparedStatement psDispenseMedication = null;
            ResultSet rsCount = null;
            ResultSet rsDispenseMedication = null;
            
            try {
                // SQL query to count dispense medication records for the given PatientIC
                String querySelectCountDispense = "SELECT COUNT(*) AS countDispense FROM DispenseMedication dm " +
                                                  "JOIN Treatment t ON dm.dispenseMedication_IdTreatment = t.treatment_IdTreatment " +
                                                  "WHERE t.treatment_PatientIC = ?";
                psCount = connection.prepareStatement(querySelectCountDispense);
                psCount.setString(1, patientIC);
                rsCount = psCount.executeQuery();
                rsCount.next();
                int countDispense = rsCount.getInt("countDispense");
                 
                if (countDispense == 0) {
                    out.println("<br>Sorry, no dispensed medications found for Patient IC: " + patientIC);
                } else {
                    // SQL query to select dispense medication records for the given PatientIC
                    String querySelectDispense = "SELECT dm.*, t.* FROM DispenseMedication dm " +
                                                 "JOIN Treatment t ON dm.dispenseMedication_IdTreatment = t.treatment_IdTreatment " +
                                                 "WHERE t.treatment_PatientIC = ?";
                    psDispenseMedication = connection.prepareStatement(querySelectDispense);
                    psDispenseMedication.setString(1, patientIC);
                    rsDispenseMedication = psDispenseMedication.executeQuery();

                    out.println("<h2>Dispensed Medication Report for Patient IC: " + patientIC + "</h2>");
                    out.println("<table border=\"1\" align=\"center\" style=\"border-collapse:collapse;\">");
                    out.println("<tr>" +
                                    "<th>Id Treatment</th>" +
                                    "<th>Medication Code</th>" +
                                    "<th>Usage Method</th>" +
                                    "<th>Quantity</th>" +
                                    "<th>Total Price</th>" +
                                    "<th>Illness</th>" +
                                "</tr>");
                 
                    // Display dispense medication records in the table
                    while (rsDispenseMedication.next()) {
                        int idTreatment = rsDispenseMedication.getInt("dispenseMedication_IdTreatment");
                        String medicationCode = rsDispenseMedication.getString("dispenseMedication_MedicationCode");
                        String usageMethod = rsDispenseMedication.getString("dispenseMedication_UsageMethod");
                        int quantity = rsDispenseMedication.getInt("dispenseMedication_Quantity");
                        double totalPrice = rsDispenseMedication.getDouble("dispenseMedication_TotalPrice");
                        String illness = rsDispenseMedication.getString("treatment_Illness");
                     
                        out.println("<tr><td>" + idTreatment + "</td>" +
                                    "<td>" + medicationCode + "</td>" +
                                    "<td><center>" + usageMethod + "</center></td>" +
                                    "<td><center>" + quantity + "</center></td>" +
                                    "<td><center>" + totalPrice + "</center></td>" +
                                    "<td><center>" + illness + "</center></td>" +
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
                if (rsDispenseMedication != null) {
                    try { rsDispenseMedication.close(); } catch (SQLException e) { out.println(e); }
                }
                if (psCount != null) {
                    try { psCount.close(); } catch (SQLException e) { out.println(e); }
                }
                if (psDispenseMedication != null) {
                    try { psDispenseMedication.close(); } catch (SQLException e) { out.println(e); }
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
