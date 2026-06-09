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
        <title>Report of All Patients </title> 
    </head> 
    <body> 
        <form style="max-width: 1000px">

            <%  
            try{ 
                //declaration to create MySQL statement 
                Statement statementSQL = connection.createStatement(); 
              
                String querySelectCountPatient = "SELECT COUNT(*) AS countPatient FROM Patient"; 
                 
                ResultSet rsPatient = statementSQL.executeQuery(querySelectCountPatient); 
                rsPatient.next(); 
                int countPatient = rsPatient.getInt("countPatient"); 
                 
                if (countPatient == 0) { 
                    out.println("<br>Sorry, no registered Patient yet! No record in Patient Table"); 
                }  
                else  
                {  
                    //statement/query MySQL select  
                    //untuk dapat data supplier dari table supplier 
                    String querySelectPatient="Select * from Patient"; 
 
                    //Declare ResultSet bagi setiap row dalam table kursus 
                    ResultSet rowPatient = statementSQL.executeQuery(querySelectPatient); 
 
                    out.println("<h2>List of Patient</h2>"); 
                    out.println("<table border=\"1\" align=\"center\" style=\"border-collapse:collapse;\">"); 
                    out.println("<tr>" 
                                    + "<th>Identity Card </th>" 
                                    + "<th>Name</th>" 
                                    + "<th>Gender</th>" 
                                    + "<th>Phone Number</th>" 
                                    + "<th>Date Of Birth</th>" 
                                    + "<th>Registration Date</th>" 
                                    + "<th>Registration Time</th>" 
                                    + "<th>Address</th>" 
                            + "</tr> "); 
                            // Format the date to dd/MM/yyyy for display
                            SimpleDateFormat dbFormat = new SimpleDateFormat("yyyy-MM-dd");
                            SimpleDateFormat displayFormat = new SimpleDateFormat("dd/MM/yyyy");
                    //how to display 
                    while(rowPatient.next()) 
                    { 
                        //declare attribut dalam table patient
                        String patientIC = rowPatient.getString("patient_IC"); 
                        String name = rowPatient.getString("patient_Name"); 
                        String gender = rowPatient.getString("patient_Gender"); 
                        String noTel = rowPatient.getString("patient_PhoneNumber");                     
                        String dob = rowPatient.getString("patient_DateOfBirth"); 
                        String dateRegister = rowPatient.getString("patient_RegistrationDate"); 
                        String timeRegister = rowPatient.getString("patient_RegistrationTime"); 
                        String address = rowPatient.getString("patient_Address"); 
                        
                        String formattedDate = displayFormat.format(dbFormat.parse(dob));
                        String formattedRDate = displayFormat.format(dbFormat.parse(dateRegister));
                        //papar rekod patient di dalam table  
                        out.println("<tr><td>"+patientIC + "</td>" 
                                + "<td>" + name +"</td>" 
                                + "<td><center>"+ gender+"</center></td>" 
                                + "<td><center>"+ noTel+"</center></td>" 
                                + "<td><center>"+ formattedDate+"</center></td>" 
                                + "<td><center>"+ formattedRDate+"</center></td>" 
                                + "<td><center>"+ timeRegister+"</center></td>" 
                                + "<td><center>"+ address+"</center></td>" 
                                + "</tr>"); 
                    }// end while 
                }//end else 
                 out.println("</table>"); 
            }// end try 
            catch(SQLException sqlExp) 
            { 
                request.setAttribute("error", sqlExp); 
                out.println(sqlExp); 
            } 
            finally{ 
                if (connection !=null) 
                    connection.close(); 
            } 
            %> 
            <div style="text-align: center">
                <input type="button" value="Back" onclick="window.location.href = 'clerkMenu.jsp'">
            </div>
        </form>
    </body> 
</html>