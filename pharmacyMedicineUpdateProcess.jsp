<%@include file="connectionDB.jsp" %> 
<% 
    try { 
        PreparedStatement psUpdate = null; 
        PreparedStatement psUpdate2 = null; 
        
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        String code = request.getParameter("code");
                         
        String updateSQL = "UPDATE Medication SET medication_Quantity = ? WHERE medication_Code = ?"; 
        psUpdate = connection.prepareStatement(updateSQL); 
        psUpdate.setInt(1, quantity);
        psUpdate.setString(2, code);
         
        int i = psUpdate.executeUpdate(); 
         
        if (i >= 1) {
            String updateSQL2 = "UPDATE StockMedication SET stockMedication_Quantity = ? WHERE stockMedication_medicationCode = ?"; 
            psUpdate2 = connection.prepareStatement(updateSQL2); 
            psUpdate2.setInt(1, quantity);
            psUpdate2.setString(2, code);
         
            int j = psUpdate2.executeUpdate();
            if (j >= 0) {
                out.println("<script>alert('Record Updated Successfully!'); window.location.href='pharmacyMedicineUpdate.jsp';</script>"); 
            } else {
                out.println("<script>alert('Fail to Update table StockMedication!'); window.location.href='pharmacyMedicineUpdate.jsp';</script>"); 
            }
        } else {
            out.println("<script>alert('Fail to Update table Medication'); window.location.href='pharmacyMedicineUpdate.jsp';</script>"); 
        }
    } catch (SQLException sqlExp) { 
        request.setAttribute("error", sqlExp); 
        out.println(sqlExp); 
    } finally { 
        if (connection != null) connection.close(); 
    }      
%>
