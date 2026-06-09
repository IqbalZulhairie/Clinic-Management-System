<%-- 
    Document   : clerkPatientRegister.jsp
    Created on : 7 July 2024, 10:58:12 pm
    Author     : Iqbal
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@include file = "header.jsp" %>
<link rel="stylesheet" type="text/css" href="style.css">
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Patient Registration Form</title>
        <script>
            function validate(){
                let noIC = document.forms["RegisterForm"]["noIC"].value;
                let name = document.forms["RegisterForm"]["name"].value;
                let gender = document.forms["RegisterForm"]["gender"].value;
                let noTel = document.forms["RegisterForm"]["noTel"].value;
                let date = document.forms["RegisterForm"]["date"].value;
                let rDate = document.forms["RegisterForm"]["rDate"].value;
                let address = document.forms["RegisterForm"]["address"].value;
                let allergy = document.forms["RegisterForm"]["allergy"].value;
                
                if (noIC === "" || noIC.length !== 12) {
                    alert("Please Fill In IC Number (12 Numbers)");
                    document.forms["RegisterForm"]["noIC"].select();
                    document.forms["RegisterForm"]["noIC"].focus();
                    return false;
                }//ending if (noIC==="")
                
                if (name === "") {
                    alert("Please Fill In Name");
                    document.forms["RegisterForm"]["name"].select();
                    document.forms["RegisterForm"]["name"].focus();
                    return false;
                }//ending if (name==="")
                
                if (gender === "") {
                    alert("Please Choose Gender");
                    document.forms["RegisterForm"]["gender"].focus();
                    return false;
                }//ending if (gender==="")
                
                if (noTel === "") {
                    alert("Please Fill In Phone Number");
                    document.forms["RegisterForm"]["noTel"].select();
                    document.forms["RegisterForm"]["noTel"].focus();
                    return false;
                }//ending if (noTel==="")
                
                //isNaN - is not a number
                //jika no tel adlh simbol@huruf, maka alert
                if (isNaN(noTel)){
                    alert("Input not Valid, Phone Number must be in Digits");
                    document.forms["RegisterForm"]["noTel"].select();
                    document.forms["RegisterForm"]["noTel"].focus();
                    return false;
                }
                
                if (noTel.length < 10){
                    alert("Phone Number Should be 10 Digits,\n\
                           \n\Phone Number Length : " + noTel.length);
                    document.forms["RegisterForm"]["noTel"].select();
                    document.forms["RegisterForm"]["noTel"].focus();
                    return false;
                }
                
                if (date === "") {
                    alert("Please select Date Of Birth");
                    document.forms["RegisterForm"]["date"].select();
                    document.forms["RegisterForm"]["date"].focus();
                    return false;
                }//ending if (date==="")
                
                if (rDate === "") {
                    alert("Please Fill In the Registration Date");
                    document.forms["RegisterForm"]["rDate"].select();
                    document.forms["RegisterForm"]["rDate"].focus();
                    return false;
                }//ending if (rDate==="")
                
                if (address === "") {
                    alert("Please Fill In Address");
                    document.forms["RegisterForm"]["address"].select();
                    document.forms["RegisterForm"]["address"].focus();
                    return false;
                }//ending if (address==="")
                
                if (allergy === "") {
                    alert("Please Fill In Allergy Section");
                    document.forms["RegisterForm"]["allergy"].select();
                    document.forms["RegisterForm"]["allergy"].focus();
                    return false;
                }//ending if (address==="")
                
                return true;
            }
        </script>
    </head>
    <body>
        
        <form name="RegisterForm" action="clerkPatientRegisterInsert.jsp" method="post">
            <h2>Patient Registration Form</h2>
            <table>
                
                <tr>
                    <td>Identification Card Number :</td>
                    <td><input type="text" name="noIC" size="20"></td>
                </tr>
                <tr>
                    <td>Name :</td>
                    <td><input type="text" name="name" size="25" maxlength="25"></td>
                </tr>
                <tr>
                    <td>Gender :</td>
                    <td><select name="gender">
                    <option value=""></option>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                    </select></td>
                </tr>
                
                <tr>
                    <td>Phone Number :</td>
                    <td><input type="number" name="noTel" ></td>
                </tr>
                <tr>
                    <td>Date Of Birth :</td>
                    <td><input type="date" name="date"></td>
                </tr>
                <tr>
                    <td>Registration Date :</td>
                    <td><input type="date" name="rDate"></td>
                </tr>
                <tr>
                    <td>Address :</td>
                    <td><textarea name="address" rows="4" cols="50"></textarea></td>
                </tr>
                <tr>
                    <td>Allergy To Medication :</td>
                    <td><input type="text" name="allergy" value="" size="30"></td>
                </tr>
            </table>
            <div style="text-align: center">
            <input type="submit" name="submitRegistrationPatient" 
                               value="Register Patient" onclick="return validate()">
            <input type="reset" value="Reset">
            <input type="button" value="Back" onclick="window.location.href='clerkMenu.jsp'">
            </div>
        </form>
    </body>
</html>
