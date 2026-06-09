<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="connectionDB.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Delete Medicine Process</title>
</head>
<body>
    <%
        String code = request.getParameter("code");

        try {
            // First, delete from StockMedication table
            String deleteStockSQL = "DELETE FROM StockMedication WHERE stockMedication_medicationCode = ?";
            PreparedStatement psDeleteStock = connection.prepareStatement(deleteStockSQL);
            psDeleteStock.setString(1, code);
            int stockRowsDeleted = psDeleteStock.executeUpdate();

            // Then, delete from Medication table
            String deleteMedicineSQL = "DELETE FROM Medication WHERE medication_Code = ?";
            PreparedStatement psDeleteMedicine = connection.prepareStatement(deleteMedicineSQL);
            psDeleteMedicine.setString(1, code);
            int medicineRowsDeleted = psDeleteMedicine.executeUpdate();

            if (stockRowsDeleted > 0 && medicineRowsDeleted > 0) {
                out.println("<script>alert('Medicine Deleted Successfully!'); window.location.href='pharmacyMedicineDelete.jsp';</script>");
            } else {
                out.println("<script>alert('Failed to Delete Medicine'); window.location.href='pharmacyMedicineDelete.jsp';</script>");
            }

            // Close prepared statements
            if (psDeleteStock != null) psDeleteStock.close();
            if (psDeleteMedicine != null) psDeleteMedicine.close();
        } catch (SQLException sqlExp) {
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
    %>
</body>
</html>
