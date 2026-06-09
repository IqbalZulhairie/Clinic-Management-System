<%-- 
    Document   : clerkTreatmentRegister.jsp
    Created on : 7 July 2024, 10:58:12 pm
    Author     : Iqbal
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@include file="header.jsp" %>
<link rel="stylesheet" type="text/css" href="style.css">
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Patient Registration Form</title>
        <script>
            function validate() {
                let treatmentID = document.forms["RegisterForm"]["treatmentID"].value;
                let patientIC = document.forms["RegisterForm"]["patientIC"].value;
                let treatmentDate = document.forms["RegisterForm"]["treatmentDate"].value;
                let doctorIC = document.forms["RegisterForm"]["doctorIC"].value;
                let illness = document.forms["RegisterForm"]["illness"].value;

                if (treatmentID === "") {
                    alert("Please Fill In Treatment ID");
                    document.forms["RegisterForm"]["treatmentID"].select();
                    document.forms["RegisterForm"]["treatmentID"].focus();
                    return false;
                }//ending if (treatmentID==="")

                if (patientIC === "" || patientIC.length !== 12) {
                    alert("Please Fill In Patient IC Number (12 Numbers)");
                    document.forms["RegisterForm"]["patientIC"].select();
                    document.forms["RegisterForm"]["patientIC"].focus();
                    return false;
                }//ending if (patientIC==="")

                if (treatmentDate === "") {
                    alert("Please select Treatment Date");
                    document.forms["RegisterForm"]["treatmentDate"].select();
                    document.forms["RegisterForm"]["treatmentDate"].focus();
                    return false;
                }//ending if (treatmentDate==="")

                if (treatmentTime === "") {
                    alert("Please select Treatment Time");
                    document.forms["RegisterForm"]["treatmentTime"].select();
                    document.forms["RegisterForm"]["treatmentTime"].focus();
                    return false;
                }//ending if (treatmentTime==="")

                if (illness === "") {
                    alert("Please Fill In Illness  Section");
                    document.forms["RegisterForm"]["illness"].select();
                    document.forms["RegisterForm"]["illness"].focus();
                    return false;
                }//ending if (illness==="")

                if (doctorIC === "" || doctorIC.length !== 12) {
                    alert("Please Fill In Doctor IC Number (12 Numbers)");
                    document.forms["RegisterForm"]["doctorIC"].select();
                    document.forms["RegisterForm"]["doctorIC"].focus();
                    return false;
                }//ending if (doctorIC==="")

                return true;
            }
        </script>
    </head>
    <body>

        <form name="RegisterForm" action="clerkTreatmentRegisterInsert.jsp" method="post">
            <h2>Treatment Registration Form</h2>
            <table>

                <tr>
                    <td>Treatment ID :</td>
                    <td><input type="text" name="treatmentID" size="20" value="" maxlength="5"></td>
                </tr>
                <tr>
                    <td>Patient Identity Card :</td>
                    <td><input type="text" name="patientIC" size="20" maxlength="12"></td>
                </tr>
                <tr>
                    <td>Treatment Date :</td>
                    <td><input type="date" name="treatmentDate"></td>
                </tr>
                <tr>
                    <td>Treatment Time :</td>
                    <td><input type="time" name="treatmentTime"></td>
                </tr>
                <tr>
                    <td>Illness Experienced by Patient  :</td>
                    <td><textarea name="illness" rows="4" cols="50"></textarea></td>
                </tr>
                <tr>
                    <td>Doctor Identity Card :</td>
                    <td><input type="text" name="doctorIC" value="" size="20" maxlength="12"></td>
                </tr>
            </table>
            <div style="text-align: center">
                <input type="submit" name="submitRegistrationTreatment" 
                       value="Register Treatment" onclick="return validate()">
                <input type="reset" value="Reset">
                <input type="button" value="Back" onclick="window.location.href = 'clerkMenu.jsp'">
            </div>
        </form>
    </body>
</html>
