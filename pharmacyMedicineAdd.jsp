<%-- 
    Document   : pharmacyMedicineAdd.jsp.jsp
    Created on : 8 July 2024, 9:58:12 AM
    Author     : Iqbal
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="header.jsp" %>
<link rel="stylesheet" type="text/css" href="style.css">
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Medicine Form</title>
        <script>
            function validate(){
                let code = document.forms["RegisterForm"]["code"].value;
                let name = document.forms["RegisterForm"]["name"].value;
                let category = document.forms["RegisterForm"]["category"].value;
                let quantity = document.forms["RegisterForm"]["quantity"].value;
                
                if (code === "") {
                    alert("Please Fill In Medication Code");
                    document.forms["RegisterForm"]["code"].select();
                    document.forms["RegisterForm"]["code"].focus();
                    return false;
                }//ending if (code==="")
                
                if (name === "") {
                    alert("Please Fill In Medication Name");
                    document.forms["RegisterForm"]["name"].select();
                    document.forms["RegisterForm"]["name"].focus();
                    return false;
                }//ending if (name==="")
                
                if (category === "") {
                    alert("Please Choose Medication Category");
                    document.forms["RegisterForm"]["category"].focus();
                    return false;
                }//ending if (category==="")
                
                if (quantity === "") {
                    alert("Please Fill In Medication Quantity");
                    document.forms["RegisterForm"]["quantity"].select();
                    document.forms["RegisterForm"]["quantity"].focus();
                    return false;
                }//ending if (quantity==="")
                
                return true;
            }
        </script>
    </head>
    <body>
        <form name="RegisterForm" action="pharmacyMedicineAddProcess.jsp" method="post">
            <h2>Add Medicine Form</h2>
            <table>
                
                <tr>
                    <td>Medication Code :</td>
                    <td><input type="text" name="code" size="25" maxlength="5"></td>
                </tr>
                <tr>
                    <td>Medication Name :</td>
                    <td><input type="text" name="name" size="25"></td>
                </tr>
                <tr>
                    <td>Medication Category :</td>
                    <td><select name="category">
                    <option value=""></option>
                    <option value="D">Fever</option>
                    <option value="A">Antibiotic</option>
                    <option value="S">Cold</option>
                    <option value="SF">Nervous</option>
                    <option value="TS">Pain Relief</option>
                    </select></td>
                </tr>
                
                <tr>
                    <td>Medication Quantity :</td>
                    <td><input type="number" name="quantity" max="9999"></td>
                </tr>
            </table>
            <div style="text-align: center">
            <input type="submit" name="addMedicine" 
                               value="Add Medicine" onclick="return validate()">
            <input type="reset" value="Reset">
            <input type="button" value="Back" onclick="window.location.href='pharmacyMenu.jsp'">
            </div>
        </form>
    </body>
</html>
