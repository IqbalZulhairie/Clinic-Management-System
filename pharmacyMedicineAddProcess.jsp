<html>
    <head>
        <title>Registration Data</title>
    </head>
    <body>
        <%@include file="connectionDB.jsp" %>
        
        <%
            PreparedStatement ps = null;
            PreparedStatement ps2 = null;
            
            try{
                //declaration variable
                String code;
                String name;
                String category;
                int quantity;

                //request parameter(form element name)
                //and assign to the declared variable
                code = request.getParameter("code");
                name = request.getParameter("name");
                category = request.getParameter("category");
                quantity = Integer.parseInt(request.getParameter("quantity"));
                
                String sqlInsert= "INSERT INTO Medication"
                        + "(Medication_code, Medication_name, "
                        + "Medication_Category, Medication_Quantity) "
                        + "VALUES (?, ?, ?, ?)";
                        
                ps = connection.prepareStatement(sqlInsert);
                ps.setString(1, code);
                ps.setString(2, name);
                ps.setString(3, category);
                ps.setInt(4, quantity);
                
                
                int i = ps.executeUpdate();

                if (i > 0) {
                
                    String sqlInsert2= "INSERT INTO StockMedication"
                        + "(StockMedication_MedicationCode, StockMedication_Quantity)"
                        + "VALUES (?, ?)";
                        
                    ps2 = connection.prepareStatement(sqlInsert2);
                    ps2.setString(1, code);
                    ps2.setInt(2, quantity);
                    int j = ps2.executeUpdate();
                    
                    if(j>0){
                        out.println("<script>alert(' Medicine Added Successfully'); " 
                            + "window.location.href='pharmacyMedicineAdd.jsp';</script>"); 
                    }
                    else{
                        out.println("<script>alert(' Failed To Add Medicine to table Medicine'); " 
                            + "window.location.href='pharmacyMedicineAdd.jsp';</script>");
                    }

                } else {
                    out.println("<script>alert('Failed to Add Medicine');</script>");
                }
            }//close try
            catch (SQLException sqlError){
                request.setAttribute("Error : ", sqlError);
                out.println("<script>alert('Medication Code Already Exists.')</script>");
                //out.println(sqlError);
            }
            finally{
                if(ps != null)
                    ps.close();
                if(ps2 != null)
                    ps2.close();
                if(connection !=null)
                    connection.close();
            }
        %>
    </body>
</html>