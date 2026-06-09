<%--  
    Document   : pharmacyMedicineUpdate.jsp 
    Created on : 7 July 2024, 6:15:56 AM 
    Author     : Iqbal
--%> 
<%@page contentType="text/html" pageEncoding="UTF-8"%> 
<%@include file = "connectionDB.jsp" %> 
<%@include file="header.jsp" %>
<link rel="stylesheet" type="text/css" href="style.css">
<!DOCTYPE html> 
<html> 
    <head> 
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"> 
        <title>Update Medicine</title> 
        <script>
            function validate() {
                let quantity = document.forms["updateForm"]["quantity"].value;
                if (quantity === "") {
                    alert("Please Fill In Quantity");
                    document.forms["updateForm"]["quantity"].select();
                    document.forms["updateForm"]["quantity"].focus();
                    return false;
                }
                //isNaN - is not a number
                if (isNaN(quantity)) {
                    alert("Input not Valid, Quantity must be in Digits");
                    document.forms["updateForm"]["quantity"].select();
                    document.forms["updateForm"]["quantity"].focus();
                    return false;
                }

                if (quantity.length > 4) {
                    alert("Mamimum Quntity only 9999,\n\
                               \n\Quantity : " + quantity);
                    document.forms["updateForm"]["quantity"].select();
                    document.forms["updateForm"]["quantity"].focus();
                    return false;
                }
                return true;
            }
        </script>
    </head> 
    <body>
        <% 
            Statement statementSQL = connection.createStatement();
            String select = "SELECT medication_Code, medication_Name FROM Medication";
            ResultSet rs = statementSQL.executeQuery(select);
        %> 
        <form name="searchForm" action="pharmacyMedicineUpdate.jsp" method="post"> 
            <h2>Update Medicine</h2>
            <table>

                <tr>
                    <td>Select Medication :</td>
                    <td><select name="code">
                            <%
                                while (rs.next()) {
                                    String code = rs.getString("medication_Code");
                                    String name = rs.getString("medication_Name");
                            %>
                            <option value="<%= code %>"><%= code + " " + name %></option>
                            <%
                                }
                            %>
                        </select></td>
                </tr>

            </table>
            <div style="text-align: center">
                <input type="submit" name="search" value="Search">
                <input type="button" value="Back" onclick="window.location.href = 'pharmacyMenu.jsp'">
            </div>
        </form> 
        <%  
            if (request.getParameter("search") != null && !(request.getParameter("code").equals(""))) {
                try { 
                    String code = request.getParameter("code"); 
                                 
                    String select2 = "SELECT * FROM Medication WHERE Medication_Code = '" + code + "'"; 
                    Statement SQL = connection.createStatement(); 
                    ResultSet rs2 = SQL.executeQuery(select2);
                 
                    if (rs2.next()) {
                        int quantity = rs2.getInt("medication_Quantity");
        %>
        <form name="updateForm" action="pharmacyMedicineUpdateProcess.jsp" method="post" onsubmit="return validate()"> 
            <h2>Medicine Details</h2>
            <table style="text-align: left">
                <tr>
                    <td>Medication Name :</td>
                    <td><%= rs2.getString("medication_Name") %></td>
                </tr>
                <tr>
                    <td>Medication Code :</td>
                    <td><%= rs2.getString("medication_Code") %></td>
                </tr>
                <tr>
                    <td>Medication Category :</td>
                    <td><%= rs2.getString("medication_Category") %></td>
                </tr>
                <tr>
                    <td>Medication Quantity :</td>
                    <td><input type="text" name="quantity" value="<%= quantity %>"></td>
                </tr>
            </table>
            <br> 
            <div style="text-align: center">
                <input type="submit" name="update" value="Update Quantity">
                <input type="hidden" name="code" value="<%= rs2.getString("medication_Code") %>">
            </div>
        </form> 
        <%
                    } else {
                        out.println("<script>alert('Medication code not found');</script>");
                    }
                } catch (SQLException sqlExp) { 
                    request.setAttribute("error", sqlExp); 
                    out.println(sqlExp); 
                } finally { 
                    if (connection != null) 
                        connection.close(); 
                } 
            }
        %> 
    </body> 
</html>
