<%--  
    Document   : clerkPatientDelete.jsp 
    Created on : 7 July 2024, 5:15:52 PM 
    Author     : Iqbal
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="connectionDB.jsp" %>
<%@include file = "header.jsp" %>
<%@page import="java.sql.*" %>
<%@page import="java.text.SimpleDateFormat" %>
<link rel="stylesheet" type="text/css" href="style.css">
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Patient</title>
    </head>
    <body>
        <form name="patientDeleteForm" action="clerkPatientDelete.jsp" method="get">
            <h2>Delete Patient Data</h2>
            <table>
                <tr>
                    <td>Patient IC Number :</td>
                    <td><input type="text" name="patientIC" size="15"></td>
                </tr>
            </table>
            <div style="text-align: center">
            <input type="submit" name="deletePatient" value="Delete Patient"  
                   onclick="if (confirm('Are you sure you want to delete this?'))
                        {
                            form.action = 'clerkPatientDelete.jsp';
                        } else {
                            return false;
                        }"> 
            <input type="button" value="Back" onclick="window.location.href = 'clerkMenu.jsp'">
             </div>
        
        <%   
            if (request.getParameter("deletePatient") !=null  
                   &&!(request.getParameter("patientIC").equals("")))  
            { 
                Statement Delete= null, SelectCountPatientIC=null; 
                try 
                {    
                    String patientIC =  request.getParameter("patientIC"); 
                    SelectCountPatientIC = connection.createStatement(); 
                    Delete = connection.createStatement(); 
                 
                    // Check if patientIC dependent rows exist in Treatment table 
                    String querySelectCountPatientIC = "SELECT COUNT(treatment_PatientIC) " 
                            + "FROM Treatment WHERE treatment_PatientIC = '"+patientIC+"'"; 
                        
                    ResultSet rsPatientIC = SelectCountPatientIC.executeQuery(querySelectCountPatientIC); 
                    rsPatientIC.next(); 
                    int dependentRowsPatientIC = rsPatientIC.getInt(1); 
                    out.println("<br>Dependent Rows : " + dependentRowsPatientIC); 
                 
                    // Display message based on the existence of dependent rows 
                    if (dependentRowsPatientIC > 0) { 
                        out.println("<br><br>Cannot Delete Identity Card "+patientIC+".<br>" 
                                + "There are dependent Patient IC "+patientIC+" in another table"); 
                    }  
                    else  
                    { 
                        String queryDeletePatient = "DELETE FROM Patient " 
                                            + "WHERE patient_IC = '"+patientIC+"'";
 
                        int i = Delete.executeUpdate(queryDeletePatient); 
                        if(i == 1) 
                        { 
                           out.print("<br><br>Identity Card  : " +patientIC  
                                   +"<br>Record Deleted Successfully ");  
                        } 
                        else 
                        { 
                            out.println("<br><br>There is a problem in Deleting Record " 
                            + "because Identity Card : " + patientIC+ " doesn't exist" 
                            +"<br>Check Manually In Your Database");  
                        } 
                    }//end else 
                }//end try 
                catch(SQLException sqlExp) 
                { 
                    request.setAttribute("error", sqlExp); 
                    out.println(sqlExp); 
                } 
            }//end if 
        %> 
        </form>
    </body>
</html>