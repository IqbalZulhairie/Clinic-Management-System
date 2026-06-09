<%--  
    Document   : doctorProfileUpdateForm.jsp 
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
        <title>Doctor Profile Update</title> 
    </head> 
    <body>
        <%--form doctorProfieUpdate adalah utk papar hasil cari loginID dan  
            utk doctor kemaskini address dan no. telefon--%> 
        <form name="doctorProfileUpdateForm" action="doctorProfileUpdateProcess.jsp" method="get"> 
            <%   
                try { 
                 
                    Statement statement = connection.createStatement(); 
                 
                    String loginID = (String) session.getAttribute("loginID"); 
                    String querySelectDoctor = "SELECT * FROM Employee " 
                            + "where employee_LoginID= '" + loginID+"'"; 
                 
                    ResultSet rsDoctor = statement.executeQuery(querySelectDoctor); 
                    if (rsDoctor.next()){ 
                        //declare and get value from attribute in table Employee
                        String ID = rsDoctor.getString("employee_loginID"); 
                        String IC = rsDoctor.getString("employee_IC"); 
                        String Gender = rsDoctor.getString("employee_Gender"); 
                        String NoTel = rsDoctor.getString("employee_PhoneNumber"); 
                        String Address = rsDoctor.getString("employee_Address"); 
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
                <input type="submit" name="updateDoctor" value="Update Profile">
                <input type="button" value="Back" onclick="window.location.href = 'doctorMenu.jsp'">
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