<%--  
    Document   : clerkUpdatePatient.jsp 
    Created on : 7 July 2024, 11:44:52 AM 
    Author     : Iqbal
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, java.time.*, java.time.format.DateTimeFormatter, java.time.Period" %>
<%@include file="connectionDB.jsp" %>
<%@include file = "header.jsp" %>
<%@page import="java.text.SimpleDateFormat" %>
<link rel="stylesheet" type="text/css" href="style.css">
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Patient</title>
    </head>
    <body>

        <form name="patientSearchForm" action="clerkPatientUpdate.jsp" method="post">
            <h2>Update Patient Information</h2>
            <table>
                <tr>
                    <td>Patient IC Number :</td>
                    <td><input type="text" name="noIC" size="20"></td>
                </tr>
            </table>
            <div style="text-align: center">
                <input type="submit" name="searchPatient" value="Search">
                <input type="reset" name="reset" value="Reset">
                <input type="button" value="Back" onclick="window.location.href = 'clerkMenu.jsp'">
            </div>
        </form>

        <%
            if(request.getParameter("searchPatient") != null) {
                String patient_noIC = request.getParameter("noIC");
                String searchPatientSQL = "SELECT * FROM Patient WHERE patient_IC = ?";
        
                try {
                    PreparedStatement psSearchPatient = connection.prepareStatement(searchPatientSQL);
                    psSearchPatient.setString(1, patient_noIC);
                    ResultSet rs = psSearchPatient.executeQuery();

                    if(rs.next()) {
                        String dob = rs.getString("patient_DateOfBirth");
                         // Calculate age
                        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
                        LocalDate dobDate = LocalDate.parse(dob, formatter);
                        LocalDate currentDateLocal = LocalDate.now();
                        Period period = Period.between(dobDate, currentDateLocal);
                        int age = period.getYears();
                        // Format the date to dd/MM/yyyy for display
                        SimpleDateFormat dbFormat = new SimpleDateFormat("yyyy-MM-dd");
                        SimpleDateFormat displayFormat = new SimpleDateFormat("dd/MM/yyyy");
                        String formattedDate = displayFormat.format(dbFormat.parse(dob));
        %>

        <form name="PatientUpdateForm" action="clerkPatientUpdateProcess.jsp" method="post">
            <h2>Patient Details</h2>
            <table style="text-align: left">
                <tr>
                    <td>Patient IC:</td>
                    <td><%= rs.getString("patient_IC") %></td>
                </tr>
                <tr>
                    <td>Patient Name:</td>
                    <td><%= rs.getString("patient_Name") %></td>
                </tr>
                <tr>
                    <td>Patient Gender:</td>
                    <td><%= rs.getString("patient_Gender") %></td>
                </tr>
                <tr>
                    <td>Phone Number:</td>
                    <td><input type="text" name="noTel" value="<%= rs.getString("patient_PhoneNumber") %>"></td>
                </tr>
                <tr>
                    <td>Date of Birth:</td>
                    <td><%=formattedDate %></td>
                </tr>

                <tr>
                    <td>Age :</td>
                    <td><%=age%></td>
                </tr>
                <tr>
                    <td>Address:</td>
                    <td><input type="text" name="address" value="<%= rs.getString("patient_address") %>"></td>
                </tr>
                <tr>
                    <td>Allergy:</td>
                    <td><input type="text" name="allergy" value="<%= rs.getString("patient_allergy") %>"></td>
                </tr>
            </table>
                <div style="text-align: center">
                    <input type="hidden" name="patient_IC" value="<%= rs.getString("patient_IC") %>">
                    <input type="submit" name="updatePatient" value="Update Patient">
                </div>
        </form>
        <%
                    } else {
                        out.println("<script>alert('Patient not found');</script>");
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