<%--  
    Document   : doctorTreatmentDispenseInsert.jsp 
    Created on : 9 July, 2024, 12:43:10 AM 
    Author     : Iqbal
--%> 

<%@page import="java.sql.PreparedStatement"%> 
<%@page import="java.sql.ResultSet"%> 
<%@page import="java.sql.Statement"%> 
<%@page import="java.sql.SQLException"%> 
<%@page contentType="text/html" pageEncoding="UTF-8"%> 
<%@include file="connectionDB.jsp" %> 
<%@page import="java.util.Arrays"%>
<%@include file = "header.jsp" %> 
<link rel="stylesheet" type="text/css" href="style.css">
<!DOCTYPE html> 
<html> 
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <title>Add New Medicine</title> 
    </head>
    <body> 
        <form>
            <% 
                try { 
                    Statement stmtSQL = connection.createStatement(); 

                    // Declaration and get input
                    String treatmentId = request.getParameter("treatmentId"); 
                    String[] medicationCode = request.getParameterValues("code"); 
                    String[] quantityStr = request.getParameterValues("quantity"); 
                    int[] quantity = new int[quantityStr.length]; 
                    for (int i = 0; i < quantityStr.length; i++) { 
                        quantity[i] = Integer.parseInt(quantityStr[i]); 
                    }

                    String[] totalPriceStr = request.getParameterValues("total"); 
                    Double[] totalPrice = new Double[totalPriceStr.length]; 
                    for (int i = 0; i < totalPriceStr.length; i++) { 
                        totalPrice[i] = Double.parseDouble(totalPriceStr[i]); 
                    }

                    String[] usageMethod = request.getParameterValues("usage"); 

                    // Prepare statement for inserting dispense medication
                    String queryInsertDispense = "INSERT INTO DispenseMedication " 
                            + "(dispenseMedication_IdTreatment, dispenseMedication_MedicationCode, dispenseMedication_UsageMethod, dispenseMedication_Quantity, dispenseMedication_TotalPrice) " 
                            + "VALUES (?, ?, ?, ?, ?)"; 

                    // Prepare statement for updating stock
                    String updateStockQuery = "UPDATE StockMedication SET stockMedication_Quantity = stockMedication_Quantity - ? WHERE stockMedication_medicationCode = ?";

                    // Prepare statement for inserting payment
                    String insertPaymentQuery = "INSERT INTO Payment " 
                            + "(payment_IdTreatment, payment_Date, payment_Time, payment_Status, payment_TotalPayment) " 
                            + "VALUES (?, CURDATE(), CURTIME(), 'In Progress', ?)";

                    // Initialize total payment
                    Double totalPayment = 0.0;

                    out.println("<h2>Add Medication Records</h2>");
                    out.println("<table border=\"1\" align=\"center\" style=\"border-collapse:collapse;\">");
                    out.println("<tr><th>Treatment ID</th><th>Medication Code</th><th>Usage Method</th><th>Quantity</th><th>Total Price</th></tr>");

                    // Loop through each medication
                    for (int i = 0; i < medicationCode.length; i++) { 
                        // Insert dispense medication
                        PreparedStatement psDispense = connection.prepareStatement(queryInsertDispense);
                        psDispense.setInt(1, Integer.parseInt(treatmentId));
                        psDispense.setString(2, medicationCode[i]);
                        psDispense.setString(3, usageMethod[i]);
                        psDispense.setInt(4, quantity[i]);
                        psDispense.setDouble(5, totalPrice[i]);
                        int rowsInserted = psDispense.executeUpdate();

                        if (rowsInserted > 0) {
                            // Output: Display the inserted record from the DispenseMedi table in table format
                                    out.println("<tr>");
                                    out.println("<td>" + Integer.parseInt(treatmentId) + "</td>");
                                    out.println("<td>" + medicationCode[i] + "</td>");
                                    out.println("<td>" + usageMethod[i] + "</td>");
                                    out.println("<td>" + quantity[i] + "</td>");
                                    out.println("<td>" + totalPrice[i] + "</td>");
                                    out.println("</tr>");
                            // Update stock quantity 
                            PreparedStatement psUpdateStock = connection.prepareStatement(updateStockQuery);
                            psUpdateStock.setInt(1, quantity[i]);
                            psUpdateStock.setString(2, medicationCode[i]);
                            int stockUpdated = psUpdateStock.executeUpdate();

                            if (stockUpdated > 0) {
                                // Calculate total payment
                                totalPayment += totalPrice[i];

                                // Retrieve the inserted dispense medication record 
                                PreparedStatement psSelect = connection.prepareStatement("SELECT * FROM DispenseMedication WHERE dispenseMedication_IdTreatment = ? AND dispenseMedication_MedicationCode = ?");
                                psSelect.setInt(1, Integer.parseInt(treatmentId));
                                psSelect.setString(2, medicationCode[i]);
                                ResultSet rekod = psSelect.executeQuery();

                                if (rekod.next()) { 
                                    
                                } else {
                                    out.println("<tr><td colspan='5'>Failed to retrieve inserted medicine record</td></tr>");
                                }
                            } else {
                                out.println("<tr><td colspan='5'>Failed to update stock quantity</td></tr>");
                            }
                        } else {
                            out.println("<tr><td colspan='5'>Medicine insertion failed</td></tr>");
                        }
                    } // End of loop 
                    out.println("</table>");

                    // Insert payment record after all medications processed
                    PreparedStatement psInsertPayment = connection.prepareStatement(insertPaymentQuery);
                    psInsertPayment.setInt(1, Integer.parseInt(treatmentId));
                    psInsertPayment.setDouble(2, totalPayment);
                    int paymentInserted = psInsertPayment.executeUpdate();
                    if(paymentInserted>0)
                    {
                    out.println("<div style='text-align:center'>Total Price : RM"+totalPayment+"</div>");
                }


                } catch (SQLException sqlError) { 
                    request.setAttribute("error", sqlError); 
                    out.println("SQL Error: " + sqlError.getMessage()); 
                } finally { 
                    if (connection != null) connection.close(); 
                } 
            %> 
            <div style="text-align: center;padding-top: 10px">
                <input type="button" value="Back To Treatment Menu" onclick="window.location.href = 'doctorTreatmentDispense.jsp'">
            </div>
        </form>
    </body> 
</html>
