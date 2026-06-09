<%--  
    Document   : clerkProfileUpdateForm.jsp 
    Created on : 7 July 2024, 4:58:56 AM 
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
        <title>Clerk Profile Update</title> 
    </head> 
    <body>
        <%--form clerkProfieUpdate adalah utk papar hasil cari loginID dan  
            utk clerk kemaskini address dan no. telefon--%> 
        <form name="clerkProfileUpdateForm" action="clerkProfileUpdateProcess.jsp" method="get"> 
            <%   
                try { 
                 
                    Statement statement = connection.createStatement(); 
                 
                    String loginID = (String) session.getAttribute("loginID"); 
                    String querySelectClerk = "SELECT * FROM Employee " 
                            + "where employee_LoginID= '" + loginID+"'"; 
                 
                    ResultSet rsClerk = statement.executeQuery(querySelectClerk); 
                    if (rsClerk.next()){ 
                        //declare and get value from attribute in table Employee
                        String IC = rsClerk.getString("employee_IC"); 
                        String Gender = rsClerk.getString("employee_Gender"); 
                        String NoTel = rsClerk.getString("employee_PhoneNumber"); 
                        String Address = rsClerk.getString("employee_Address"); 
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
                <input type="submit" name="updateClerk" value="Update Profile">
                <input type="button" value="Back" onclick="window.location.href = 'clerkMenu.jsp'">
            </div>

            <% 
                    } //if (rsSupplier.next()) 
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