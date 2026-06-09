<%--  
    Document   : pharmacyProfileUpdateProcess.jsp 
    Created on : 7 July 2024, 6:09:56 AM 
    Author     : Iqbal 
--%> 
<%@page contentType="text/html" pageEncoding="UTF-8"%> 
<%@include file="connectionDB.jsp" %> 
<!DOCTYPE html> 
<html> 
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <title>Update Pharmacy in MySQL Process</title> 
    </head> 
    <body> 
        <%     
            try{ 
                PreparedStatement psUpdate = null; 

                String Address = request.getParameter("Address"); 
                String NoTel = request.getParameter("NoTel"); 
                String loginID = request.getParameter("loginID"); 
                                 
                String updateSQL ="UPDATE Employee SET employee_PhoneNumber = ?, " 
                        + "employee_Address = ?" 
                        + "WHERE employee_loginID = '"+loginID+"'" ; 
                psUpdate = connection.prepareStatement(updateSQL); 
                psUpdate.setString(1, NoTel); 
                psUpdate.setString(2, Address); 
                 
                int i = psUpdate.executeUpdate(); 
                 
                if (i>=1) 
                    out.println("<script>alert('Profile Updated Successfully !'); " 
                            + "window.location.href='pharmacyProfileUpdateForm.jsp';</script>"); 
                else 
                    out.println("<script>alert(' Fail to Update Profile'); " 
                            + "window.location.href='pharmacyProfileUpdateForm.jsp';</script>"); 
          } 
            catch(SQLException sqlExp) 
            { 
                request.setAttribute("error", sqlExp); 
                out.println(sqlExp); 
            } 
            finally 
            { 
                if (connection !=null) 
                    connection.close(); 
            } 
        %> 
        <br> 
    </body> 
</html>