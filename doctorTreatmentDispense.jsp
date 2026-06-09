<%--  
    Document   : doctorTreatmentDispensing.jsp 
    Created on : 8 July 2024, 6:15:56 AM 
    Author     : Iqbal
--%> 
<%@page contentType="text/html" pageEncoding="UTF-8"%> 
<%@include file = "connectionDB.jsp" %> 
<%@include file = "header.jsp" %> 
<%@page import="java.sql.*" %>
<%@page import="java.text.SimpleDateFormat" %>
<link rel="stylesheet" type="text/css" href="style.css">
<!DOCTYPE html> 
<html> 
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <title>Treatment Dispense Medicine</title> 
    </head> 
    <body>
        <form name="searchForm" action="doctorTreatmentDispense.jsp" method="post"> 
            <h2>Treatment Dispense Medicine</h2>
            <table style="text-align: left">
                <tr>
                    <td>Enter Patient IC :</td>
                    <td><input type="text" name="PatientIC" value="" required></td>
                </tr>
            </table>
            <div style="text-align: center; padding-top: 10px">
                <input type="submit" name="search" value="Search">
                <input type="button" value="Back" onclick="window.location.href = 'doctorMenu.jsp'">
            </div>
        </form> 
        <%  
            if (request.getParameter("search") != null && !(request.getParameter("PatientIC").equals(""))) {
                try { 
                    String PatientIC = request.getParameter("PatientIC"); 
                                 
                    String select2 = "SELECT * FROM Patient p JOIN Treatment t ON p.patient_IC = t.treatment_PatientIC WHERE p.patient_IC = ?"; 
                    PreparedStatement ps = connection.prepareStatement(select2);
                    ps.setString(1, PatientIC);
                    ResultSet rs2 = ps.executeQuery();
                 
                    if (rs2.next()) {
                        String Id = rs2.getString("treatment_IdTreatment");
                        String rDate =rs2.getString("treatment_Date");
                        // Format the date to dd/MM/yyyy for display
                        SimpleDateFormat dbFormat = new SimpleDateFormat("yyyy-MM-dd");
                        SimpleDateFormat displayFormat = new SimpleDateFormat("dd/MM/yyyy");
                        String formattedDate = displayFormat.format(dbFormat.parse(rDate));
        %>
        <form name="updateForm" action="doctorTreatmentUpdate.jsp" method="post"> 
            <input type="hidden" name="Id" value="<%=Id %>">
            <table>
                <h2>Treatment Details</h2>
                <tr><td>Treatment ID : </td><td><%=Id%></td></tr>
                <tr><td>Doctor IC : </td><td><%= rs2.getString("treatment_EmployeeIC") %></td></tr>
                <tr><td>Patient IC : </td><td><%= rs2.getString("patient_IC") %></td></tr>
                <tr><td>Patient Name : </td><td><%= rs2.getString("patient_Name") %></td></tr>
                <tr><td>Gender : </td><td><%= rs2.getString("patient_Gender") %></td></tr>
                <tr><td>Allergy : </td><td><%= rs2.getString("patient_Allergy") %></td></tr>
                <tr><td>Treatment Date : </td><td><%=formattedDate%></td></tr>
                <tr><td>Treatment Time : </td><td><%= rs2.getTime("treatment_Time") %></td></tr>
                <tr><td>Illness : </td><td><input type="text" name="illness" value="<%= rs2.getString("treatment_Illness") %>"></td></tr>
            </table>
            <br>
            <div style="text-align: center">
                <input type="submit" name="updateIllness" value="Save and Give Medicine">
            </div>

            <%
                        } else {
                            out.println("<script>alert('Patient IC Not Found');</script>");
                        }
                    } catch (SQLException sqlExp) { 
                        request.setAttribute("error", sqlExp); 
                        out.println(sqlExp); 
                    } finally { 
                        if (connection != null) 
                            connection.close(); 
                    } 
                }
            %> 
        </form> 
    </body> 
</html>
