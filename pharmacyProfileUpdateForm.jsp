<%--  
    Document   : pharmacyProfileUpdateForm.jsp 
    Created on : 8 July 2024, 9:58:56 AM 
    Author     : Iqbal
--%> 
<%@page contentType="text/html" pageEncoding="UTF-8"%> 
<%@include file = "connectionDB.jsp" %> 
<%@include file = "header.jsp" %> 
<link rel="stylesheet" type="text/css" href="style.css">
<!DOCTYPE html> 
<html> 
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <title>Pharmacy Profile Update</title> 
    </head> 
    <body>
        <%--form pharmacyProfieUpdate adalah utk papar hasil cari loginID dan  
            utk pharmacy kemaskini address dan no. telefon--%> 
        <form name="pharmcaykProfileUpdateForm" action="pharmacyProfileUpdateProcess.jsp" method="get"> 
            <%   
                try { 
                    String loginID = (String) session.getAttribute("loginID"); 
                    Statement statement = connection.createStatement(); 
                    String querySelectPharmacy = "SELECT * FROM Employee " 
                            + "where employee_LoginID= '" + loginID+"'"; 
                 
                    ResultSet rsPharmacy = statement.executeQuery(querySelectPharmacy); 
                    if (rsPharmacy.next()){ 
                        //declare and get value from attribute in table Employee
                        String ID = rsPharmacy.getString("employee_loginID"); 
                        String IC = rsPharmacy.getString("employee_IC"); 
                        String Gender = rsPharmacy.getString("employee_Gender"); 
                        String NoTel = rsPharmacy.getString("employee_PhoneNumber"); 
                        String Address = rsPharmacy.getString("employee_Address"); 
            %> 
            <h2>Update Profile</h2>
            <input type="hidden" name="loginID" value="<%=loginID %>"> 
            <table>
                <thead>
                    <tr>
                        <th>Login ID</th>
                        <th>Identity Card Number</th>
                        <th>Name</th>
                        <th>Gender</th>
                    </tr>
                </thead>
                <tbody>
                    <%out.println("<td>" + loginID + "</td>");%>
                    <%out.println("<td>" + IC + "</td>");%> 
                    <%out.println("<td>" + Name + "</td>");%> 
                    <%out.println("<td>" + Gender + "</td>");%> 
                </tbody>
            </table>
            <table>
                <tr>
                    <td>Phone Number :</td>
                    <td><input type="text" name="NoTel" value="<%=NoTel%>"></td>
                </tr>
                <tr>
                    <td>Address :</td>
                    <td><input type="text" name="Address" value="<%=Address%>"></td>
                </tr>
            </table>
            <!-- button submit--> 
            <div style="text-align: center; padding-top: 10px">
                <input type="submit" name="updatePharmacy" value="Update Profile">
                <input type="button" value="Back" onclick="window.location.href = 'pharmacyMenu.jsp'">
            </div>

            <% 
                    } 
                }//try 
                catch(SQLException sqlExp) 
                { 
                    request.setAttribute("error", sqlExp); 
                    out.println(sqlExp); 
                } 
                finally { 
                    if (connection != null) 
                        connection.close(); 
                } 
            %>  
        </form> 
    </body> 
</html>