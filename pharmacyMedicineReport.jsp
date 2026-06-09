<%--  
    Document   : pharmacyMedicineReport.jsp 
    Created on : 8 July 2024, 3:10:56 PM 
    Author     : Iqbal 
--%> 

<!DOCTYPE html> 
<html> 
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <title>Report of All Medicines</title> 
        <%@include file="connectionDB.jsp" %> 
        <%@include file="header.jsp" %>
        <link rel="stylesheet" type="text/css" href="style.css">
    </head> 
    <body> 
        <form>
            <%  
        try { 
            // Declaration to create MySQL statement 
            Statement statementSQL = connection.createStatement(); 
              
            String querySelectCountMedication = "SELECT COUNT(*) AS countMedication FROM Medication"; 
                 
            ResultSet rsMedicationCount = statementSQL.executeQuery(querySelectCountMedication); 
            rsMedicationCount.next(); 
            int countMedication = rsMedicationCount.getInt("countMedication"); 
                 
            if (countMedication == 0) { 
                out.println("<br>Sorry, no medicines found! No record in Medication Table"); 
            } else {  
                // Statement/query MySQL select 
                String querySelectMedication = "SELECT * FROM Medication"; 
 
                // Declare ResultSet for each row in the Medication table 
                ResultSet rowMedication = statementSQL.executeQuery(querySelectMedication); 
 
                out.println("<h2>List of Medicines</h2>"); 
                out.println("<table border=\"1\" align=\"center\" style=\"border-collapse:collapse;\">"); 
                out.println("<tr>" 
                                + "<th>Medication Code</th>" 
                                + "<th>Medication Name</th>" 
                                + "<th>Medication Category</th>" 
                                + "<th>Medication Quantity</th>" 
                            + "</tr>"); 
                 
                // Display each record 
                while (rowMedication.next()) { 
                    // Declare attributes in the Medication table 
                    String medicationCode = rowMedication.getString("medication_Code"); 
                    String medicationName = rowMedication.getString("medication_Name"); 
                    String medicationCategory = rowMedication.getString("medication_Category"); 
                    int medicationQuantity = rowMedication.getInt("medication_Quantity"); 
                     
                    // Display medication records in the table  
                    out.println("<tr><td>" + medicationCode + "</td>" 
                                + "<td>" + medicationName + "</td>" 
                                + "<td><center>" + medicationCategory + "</center></td>" 
                                + "<td><center>" + medicationQuantity + "</center></td>" 
                                + "</tr>"); 
                } // end while 
                out.println("</table>"); 
            } // end else 
        } // end try 
        catch (SQLException sqlExp) { 
            request.setAttribute("error", sqlExp); 
            out.println(sqlExp); 
        } 
        finally { 
            if (connection != null) { 
                connection.close(); 
            } 
        } 
            %> 
            <div style="text-align: center; padding-top: 10px; padding-bottom: 20px;">
                <input type="button" value="Back" onclick="window.location.href = 'pharmacyMenu.jsp'">
            </div>
        </form>

    </body> 
</html>
