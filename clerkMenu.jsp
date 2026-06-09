<html>
    <head>
        <title>Registration Details</title>
    </head>
    <body>
        <%@include file="connectionDB.jsp" %>
        <%@include file="header.jsp" %>
        <link rel="stylesheet" type="text/css" href="style.css">
        <%@page import="java.sql.*" %>
        <%@page import="java.text.SimpleDateFormat" %>
        <form action="#" style="max-width: 700px">
            <h2>Registration Details</h2>
            <%
            Statement stmtSQLlogin = null;
            PreparedStatement ps = null;
            
            try{
                stmtSQLlogin = connection.createStatement();
                
                // Declaration of variables
                String loginID;
                String password;
                String noIC;
                String name;
                String gender;
                String position;
                String noTel;
                String date;
                String address;

                // Request parameters from the form
                loginID = request.getParameter("loginID");
                password = request.getParameter("password");
                noIC = request.getParameter("noIC");
                name = request.getParameter("name");
                gender = request.getParameter("gender");
                position = request.getParameter("position");
                noTel = request.getParameter("noTel");
                date = request.getParameter("date");
                address = request.getParameter("address");

                // Insert into Login table
                String sqlInsertLogin = "INSERT INTO Login (login_loginID, login_password) VALUES (?, ?)";
                ps = connection.prepareStatement(sqlInsertLogin);
                ps.setString(1, loginID);
                ps.setString(2, password);
                int rowLogin = ps.executeUpdate();
                
                if (rowLogin > 0){
                    out.println("<br><b>LoginID and Password Registered Successfully!</b><br>");
                    // Display output
                    out.println("<br>Login ID: " + loginID);
                    out.println("<br>Password: " + password + "<br>");
                } else {
                    out.println("<br>Failed to Register LoginID and Password!");
                }
                
                // Insert into Employee table
                String sqlInsertEmployee = "INSERT INTO Employee (employee_LoginID, employee_IC, employee_Name, employee_Gender, employee_Position, employee_PhoneNumber, employee_DateOfBirth, employee_Address) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
                ps = connection.prepareStatement(sqlInsertEmployee);
                ps.setString(1, loginID);
                ps.setString(2, noIC);
                ps.setString(3, name);
                ps.setString(4, gender);
                ps.setString(5, position);
                ps.setString(6, noTel);
                ps.setString(7, date);  // Directly use the received date
                ps.setString(8, address);
                int rowEmployee = ps.executeUpdate();

                if (rowEmployee > 0) {
                    out.println("<br><b>Employee Data Successfully Registered!</b><br>");
                    String positionText;
                    switch (position) {
                        case "D":
                            positionText = "Doctor";
                            break;
                        case "P":
                            positionText = "Pharmacy";
                            break;
                        default:
                            positionText = "Unknown";
                            break;
                    }
                    // Format the date to dd/MM/yyyy for display
                    SimpleDateFormat dbFormat = new SimpleDateFormat("yyyy-MM-dd");
                    SimpleDateFormat displayFormat = new SimpleDateFormat("dd/MM/yyyy");
                    String formattedDate = displayFormat.format(dbFormat.parse(date));

                    out.println("<table>");
                    out.println("<thead>");
                    out.println("<tr><th>Name</th><th>IC Number</th><th>Gender</th><th>Position</th><th>Phone Number</th><th>Date of Birth</th><th>Address</th></tr>");
                    out.println("</thead>");
                    out.println("<tbody>");
                    out.println("<tr>");
                    out.println("<td>" + name + "</td>");
                    out.println("<td>" + noIC + "</td>");
                    out.println("<td>" + gender + "</td>");
                    out.println("<td>" + positionText + "</td>");
                    out.println("<td>" + noTel + "</td>");
                    out.println("<td>" + formattedDate + "</td>");
                    out.println("<td>" + address + "</td>");
                    out.println("</tr>");
                    out.println("</tbody>");
                    out.println("</table>");
                } else {
                    out.println("Failed to Register Employee Data");
                }
                        
            } catch (SQLException sqlError) {
                request.setAttribute("Error", sqlError);
                out.println(sqlError);
            } catch (java.text.ParseException parseError) {
                out.println("Date Parsing Error: " + parseError.getMessage());
            } finally {
                if (stmtSQLlogin != null) {
                    stmtSQLlogin.close();
                }
                if (ps != null) {
                    ps.close();
                }
                if (connection != null) {
                    connection.close();
                }
            }
            %>
            <input type="button" value="Back" onclick="window.location.href = 'clerkEmployeeRegister.jsp'">
        </form>
    </body>
</html>
