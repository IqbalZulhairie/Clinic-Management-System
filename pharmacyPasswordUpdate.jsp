<%--  
    Document   : ClerkPasswordUpdate.jsp 
    Created on : 8 July 2024, 9:15:56 AM 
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
        <title>Change Password</title> 
        <script>
            function validate(){
                let currentPw = document.forms["passwordUpdateForm"]["currentPw"].value;
                let newPw = document.forms["passwordUpdateForm"]["newPw"].value;
                let confirmPw = document.forms["passwordUpdateForm"]["confirmPw"].value;
                
                // Replace 'currentPWFromServer' with the actual current password from the server
                let currentPWFromServer = document.forms["passwordUpdateForm"]["oldPw"].value;
                
                if (currentPw === "") {
                    alert("Please Insert Current Password");
                    document.forms["passwordUpdateForm"]["currentPw"].select();
                    document.forms["passwordUpdateForm"]["currentPw"].focus();
                    return false;
                }
                if (currentPw !== currentPWFromServer) {
                    alert("Wrong Current Password");
                    document.forms["passwordUpdateForm"]["currentPw"].select();
                    document.forms["passwordUpdateForm"]["currentPw"].focus();
                    return false;
                }
                if (newPw === "") {
                    alert("Please Insert New Password");
                    document.forms["passwordUpdateForm"]["newPw"].select();
                    document.forms["passwordUpdateForm"]["newPw"].focus();
                    return false;
                }
                if (confirmPw === "") {
                    alert("Please Insert Password Confirmation");
                    document.forms["passwordUpdateForm"]["confirmPw"].select();
                    document.forms["passwordUpdateForm"]["confirmPw"].focus();
                    return false;
                }
                if (newPw !== confirmPw) {
                    alert("The New Password and the Confirmation Password do Not Match");
                    document.forms["passwordUpdateForm"]["confirmPw"].select();
                    document.forms["passwordUpdateForm"]["confirmPw"].focus();
                    return false;
                }
                return true;
            }
        </script>
    </head> 
    
    <body>
        <% 
            //convert session to exact value and display value 
            String loginID = (String) session.getAttribute("loginID");  
            Statement statementSQL = connection.createStatement();
            String selectCurrentPw = "SELECT login_password FROM Login "
                    + "WHERE login_loginID = '"+loginID+"' ";
            ResultSet rs = statementSQL.executeQuery(selectCurrentPw);
            String oldPw = "";
            if(rs.next()){
                oldPw = rs.getString("login_password");
            }
        %> 
        <form name="passwordUpdateForm" action="pharmacyPasswordUpdate.jsp" method="post"> 
            <h2>Change Password</h2>
            <input type="hidden" name="oldPw" value="<%=oldPw%>">
            <table style="text-align: left">
                <tr>
                    <td>Current Password :</td>
                    <td><input type="password" name="currentPw" value=""></td>
                </tr>
                <tr>
                    <td>New Password :</td>
                    <td><input type="password" name="newPw" value=""></td>
                </tr>
                <tr>
                    <td>Confirm Password :</td>
                    <td><input type="password" name="confirmPw" value=""></td>
                </tr>
            </table>
            <!-- button submit--> 
            <div style="text-align: center; padding-top: 10px">
            <input type="submit" name="updatePw" value="Update Password" onclick="return validate()">
            <input type="button" value="Back" onclick="window.location.href = 'pharmacyMenu.jsp'">
            </div>
        </form> 
    <%  
        if(request.getParameter("updatePw") != null
            &&!(request.getParameter("newPw").equals("")))
        {
            try{ 
                PreparedStatement psUpdatePw = null; 
                
                String pw = request.getParameter("newPw"); 
                                 
                String updatePwSQL ="UPDATE Login SET login_password = ? "
                        + "WHERE login_loginID = '"+loginID+"'" ; 
                psUpdatePw = connection.prepareStatement(updatePwSQL); 
                psUpdatePw.setString(1, pw);
                 
                int i = psUpdatePw.executeUpdate(); 
                 
                if (i>=1) 
                    out.println("<script>alert('Password Updated Successfully!');</script>"); 
                else 
                    out.println("<script>alert('Fail to Update Password');</script>");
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
    </body> 
</html>