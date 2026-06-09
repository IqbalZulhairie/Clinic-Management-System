<%--  
    Document   : clerkPatientReport.jsp 
    Created on : 8 July 2024, 9:10:56 AM 
    Author     : Iqbal 
--%> 

<!DOCTYPE html> 
<html> 
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <%@include file="connectionDB.jsp" %> 
        <%@include file="header.jsp" %>
        <link rel="stylesheet" type="text/css" href="style.css">
        <%@page import="java.sql.*" %>
        <%@page import="java.text.SimpleDateFormat" %>
        <title>Report of All Patients</title> 
    </head> 
    <body> 
        <form method="GET" action="clerkPatientReportbyDate.jsp" style="max-width: 1000px">
            <h2>Search Patients by Registration Date</h2>
            <table>
                <tr>
                    <td>Start Date :  <input style="width: 60%" type="date" id="startDate" name="startDate" required></td>
                    <td>End Date : <input style="width: 60%" type="date" id="endDate" name="endDate" required></td>
                </tr>
            </table>
            <%
            // Get date range parameters from request
            String startDate = request.getParameter("startDate");
            String endDate = request.getParameter("endDate");
        
            if (startDate != null && endDate != null) {
                PreparedStatement psCount = null;
                PreparedStatement psPatients = null;
                ResultSet rsCount = null;
                ResultSet rsPatients = null;
            
                try {
                    // SQL query to count patients within the date range
                    String querySelectCountPatient = "SELECT COUNT(*) AS countPatient FROM Patient WHERE patient_RegistrationDate BETWEEN ? AND ?";
                    psCount = connection.prepareStatement(querySelectCountPatient);
                    psCount.setString(1, startDate);
                    psCount.setString(2, endDate);
                    rsCount = psCount.executeQuery();
                    rsCount.next();
                    int countPatient = rsCount.getInt("countPatient");
                 
                    if (countPatient == 0) {
                        out.println("Sorry, no registered Patients found within the given date range.<br><br>");
                    } else {
                        // SQL query to select patients within the date range
                        String querySelectPatient = "SELECT * FROM Patient WHERE patient_RegistrationDate BETWEEN ? AND ?";
                        psPatients = connection.prepareStatement(querySelectPatient);
                        psPatients.setString(1, startDate);
                        psPatients.setString(2, endDate);
                        rsPatients = psPatients.executeQuery();

                        out.println("<table border=\"1\" align=\"center\" style=\"border-collapse:collapse;\">");
                        out.println("<tr>" +
                                        "<th>Identity Card</th>" +
                                        "<th>Name</th>" +
                                        "<th>Gender</th>" +
                                        "<th>Phone Number</th>" +
                                        "<th>Date Of Birth</th>" +
                                        "<th>Registration Date</th>" +
                                        "<th>Registration Time</th>" +
                                        "<th>Address</th>" +
                                        "<th>Allergy</th>" +
                                    "</tr>");
                                    // Format the date to dd/MM/yyyy for display
                                SimpleDateFormat dbFormat = new SimpleDateFormat("yyyy-MM-dd");
                                SimpleDateFormat displayFormat = new SimpleDateFormat("dd/MM/yyyy");
                        // Display patient records in the table
                        while (rsPatients.next()) {
                            String patientIC = rsPatients.getString("patient_IC");
                            String name = rsPatients.getString("patient_Name");
                            String gender = rsPatients.getString("patient_Gender");
                            String noTel = rsPatients.getString("patient_PhoneNumber");
                            String dob = rsPatients.getString("patient_DateOfBirth");
                            String dateRegister = rsPatients.getString("patient_RegistrationDate");
                            String timeRegister = rsPatients.getString("patient_RegistrationTime");
                            String address = rsPatients.getString("patient_Address");
                            String allergy = rsPatients.getString("patient_allergy");
                            String formattedDate = displayFormat.format(dbFormat.parse(dob));
                            String formattedRDate = displayFormat.format(dbFormat.parse(dateRegister));
                            out.println("<tr><td>" + patientIC + "</td>" +
                                        "<td>" + name + "</td>" +
                                        "<td><center>" + gender + "</center></td>" +
                                        "<td><center>" + noTel + "</center></td>" +
                                        "<td><center>" + formattedDate + "</center></td>" +
                                        "<td><center>" + formattedRDate + "</center></td>" +
                                        "<td><center>" + timeRegister + "</center></td>" +
                                        "<td><center>" + address + "</center></td>" +
                                        "<td><center>" + allergy + "</center></td>" +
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
                    if (rsPatients != null) {
                        try { rsPatients.close(); } catch (SQLException e) { out.println(e); }
                    }
                    if (psCount != null) {
                        try { psCount.close(); } catch (SQLException e) { out.println(e); }
                    }
                    if (psPatients != null) {
                        try { psPatients.close(); } catch (SQLException e) { out.println(e); }
                    }
                    if (connection != null) {
                        try { connection.close(); } catch (SQLException e) { out.println(e); }
                    }
                }
            }
            %>
            <div style="text-align: center">
                <button type="submit">Search</button>
                <input type="button" value="Back" onclick="window.location.href = 'clerkMenu.jsp'">
            </div>
        </form>
    </body> 
</html>
