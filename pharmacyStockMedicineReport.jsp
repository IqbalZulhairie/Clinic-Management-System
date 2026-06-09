<%--  
    Document   : pharmacyStockMedicineReport.jsp 
    Created on : 8 July 2024, 9:10:56 AM 
    Author     : Iqbal 
--%> 
 
<!DOCTYPE html> 
<html> 
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <title>Report of Stock Medicine</title>
        <%@include file="connectionDB.jsp" %> 
        <%@include file="header.jsp" %>
        <link rel="stylesheet" type="text/css" href="style.css">
    </head> 
    <body> 
        <form>
            <%
        PreparedStatement psStockMedication = null;
        ResultSet rsStockMedication = null;

        try {
            // SQL query to select medication records joined with stock medication
            String querySelectStockMedication = "SELECT m.medication_Code, m.medication_Name, m.medication_Category, m.medication_Quantity, s.stockMedication_id, s.stockMedication_Quantity " +
                                                "FROM Medication m " +
                                                "JOIN StockMedication s ON m.medication_Code = s.stockMedication_medicationCode";
            psStockMedication = connection.prepareStatement(querySelectStockMedication);
            rsStockMedication = psStockMedication.executeQuery();

            out.println("<h2>Stock Medicine Report</h2>");
            out.println("<table border=\"1\" align=\"center\" style=\"border-collapse:collapse;\">");
            out.println("<tr>" +
                            "<th>Medication Code</th>" +
                            "<th>Medication Name</th>" +
                            "<th>Medication Category</th>" +
                            "<th>Stock Medication Quantity</th>" +
                        "</tr>");

            // Display stock medication records in the table
            while (rsStockMedication.next()) {
                String medicationCode = rsStockMedication.getString("medication_Code");
                String medicationName = rsStockMedication.getString("medication_Name");
                String medicationCategory = rsStockMedication.getString("medication_Category");
                int stockMedicationQuantity = rsStockMedication.getInt("stockMedication_Quantity");

                // Mapping medication category codes to category names
                String categoryName;
                switch (medicationCategory) {
                    case "D":
                        categoryName = "Fever";
                        break;
                    case "A":
                        categoryName = "Antibiotic";
                        break;
                    case "S":
                        categoryName = "Cold";
                        break;
                    case "SF":
                        categoryName = "Nervous";
                        break;
                    case "TS":
                        categoryName = "Pain Relief";
                        break;
                    default:
                        categoryName = "Unknown";
                        break;
                }

                out.println("<tr><td>" + medicationCode + "</td>" +
                            "<td>" + medicationName + "</td>" +
                            "<td><center>" + categoryName + "</center></td>" +
                            "<td><center>" + stockMedicationQuantity + "</center></td>" +
                            "</tr>");
            }
            out.println("</table>");
        } catch (SQLException sqlExp) {
            request.setAttribute("error", sqlExp);
            out.println(sqlExp);
        } finally {
            if (rsStockMedication != null) {
                try { rsStockMedication.close(); } catch (SQLException e) { out.println(e); }
            }
            if (psStockMedication != null) {
                try { psStockMedication.close(); } catch (SQLException e) { out.println(e); }
            }
            if (connection != null) {
                try { connection.close(); } catch (SQLException e) { out.println(e); }
            }
        }
        
        %>
        <div style="text-align: center; padding-top: 10px; padding-bottom: 20px;">
                <input type="button" value="Back" onclick="window.location.href = 'pharmacyMenu.jsp'">
            </div>
        </form>
        
    </body> 
</html>
