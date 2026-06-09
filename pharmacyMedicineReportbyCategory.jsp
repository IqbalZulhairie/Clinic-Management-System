<%--  
    Document   : pharmacyMedicineReportbyCategory.jsp 
    Created on : 8 July 2024, 3:10:56 PM 
    Author     : Iqbal 
--%> 

<!DOCTYPE html> 
<html> 
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <title>Search Medicines by Category</title> 
        <%@include file="connectionDB.jsp" %> 
        <%@include file="header.jsp" %>
        <%@page import="java.sql.*" %>
        <%@page import="java.text.SimpleDateFormat" %>
        <link rel="stylesheet" type="text/css" href="style.css">
    </head> 
    <body> 
        <% 
            Statement statementSQL = connection.createStatement();
            String select = "SELECT medication_Category FROM Medication";
            ResultSet rs = statementSQL.executeQuery(select);
        %> 
        <form name="searchForm" action="pharmacyMedicineReportbyCategory.jsp" method="post"> 
            <h2>Report Medicine By Category</h2>
            <table style="text-align: left">
                <tr>
                    <td>Select Category :</td>
                    <td><select name="code">
                            <%
                                while (rs.next()) {
                                    String category = rs.getString("medication_Category");
                                    String type = ""; // Initialize type variable

                                    // Determine type based on category
                                    if (category.equals("D")) {
                                        type = "Fever";
                                    } else if (category.equals("A")) {
                                        type = "Antibiotic";
                                    } else if (category.equals("S")) {
                                        type = "Cold";
                                    } else if (category.equals("SF")) {
                                        type = "Nervous";
                                    } else if (category.equals("TS")) {
                                        type = "Pain Relief";
                                    }
                            %>
                            <option value="<%= category %>"><%= type %></option>
                            <%
                                }
                            %>
                        </select></td>
                </tr>
            </table>
            <div style="text-align: center; padding-top: 10px; padding-bottom: 20px;">
                <input type="submit" name="search" value="Search">
                <input type="button" value="Back" onclick="window.location.href = 'pharmacyMenu.jsp'">
            </div>

            <%  
            try { 
                // Get selected category from request parameter
                String category = request.getParameter("code");
            
                if (category != null && !category.isEmpty()) {
                    // Declaration to create MySQL statement
                    PreparedStatement psMedicationByCategory = connection.prepareStatement(
                        "SELECT * FROM Medication WHERE Medication_Category = ?");
                    psMedicationByCategory.setString(1, category);
                
                    ResultSet rsMedicationByCategory = psMedicationByCategory.executeQuery();
                
                    if (!rsMedicationByCategory.next()) { 
                        out.println("<br>No medications found in category: " + category); 
                    } else {  
                        out.println("<h2>Medications Category : " + category + "</h2>"); 
                        out.println("<table border=\"1\" align=\"center\" style=\"border-collapse:collapse;\">"); 
                        out.println("<tr>" 
                                        + "<th>Medication Code</th>" 
                                        + "<th>Medication Name</th>" 
                                        + "<th>Medication Category</th>" 
                                        + "<th>Medication Quantity</th>" 
                                    + "</tr>"); 
                 
                        // Display medications in the table  
                        do { 
                            String medicationCode = rsMedicationByCategory.getString("Medication_Code"); 
                            String medicationName = rsMedicationByCategory.getString("Medication_Name"); 
                            String medicationCategory = rsMedicationByCategory.getString("Medication_Category"); 
                            int medicationQuantity = rsMedicationByCategory.getInt("Medication_Quantity"); 
                     
                            out.println("<tr><td>" + medicationCode + "</td>" 
                                        + "<td>" + medicationName + "</td>" 
                                        + "<td>" + medicationCategory + "</td>" 
                                        + "<td><center>" + medicationQuantity + "</center></td>" 
                                        + "</tr>"); 
                        } while (rsMedicationByCategory.next()); 
                 
                        out.println("</table>"); 
                    } // end else
                } // end if category is selected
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
        </form> 
    </body> 
</html>
