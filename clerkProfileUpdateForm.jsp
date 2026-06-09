<%--  
    Document   : clerkUpdatePatientProcess.jsp 
    Created on : 7 July 2024, 12:44:52 PM 
    Author     : Iqbal
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="connectionDB.jsp" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Patient Update Process</title>
    </head>
    <body>
        <%
            if(request.getParameter("updatePatient") != null) {
                String patient_IC = request.getParameter("patient_IC");
                PreparedStatement psUpdatePatient = null;

                try{ 
                    PreparedStatement psUpdate = null; 

                    String Address = request.getParameter("address"); 
                    String NoTel = request.getParameter("noTel"); 
                    String Allergy = request.getParameter("allergy"); 

                    String updateSQL ="UPDATE Patient SET patient_PhoneNumber = ?, " 
                            + "patient_Address = ?, patient_Allergy = ?" 
                            + "WHERE patient_IC = '"+patient_IC+"'" ; 
                    psUpdate = connection.prepareStatement(updateSQL); 
                    psUpdate.setString(1, NoTel); 
                    psUpdate.setString(2, Address); 
                    psUpdate.setString(3, Allergy); 

                    int i = psUpdate.executeUpdate(); 

                    if (i>=1) 
                        out.println("<script>alert('Update Patient Success !'); " 
                                + "window.location.href='clerkPatientUpdate.jsp';</script>"); 
                    else 
                        out.println("<script>alert('Update Patient Failed'); " 
                                + "window.location.href='clerkPatientUpdate.jsp';</script>"); 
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
            }
        %>
        <br>
    </body>
</html>