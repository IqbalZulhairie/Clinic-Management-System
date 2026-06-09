<html>
    <head>
        <title>Registration Data</title>
        <%@include file="connectionDB.jsp" %>
        <%@include file = "header.jsp" %>
        <%@page import="java.sql.*" %>
        <%@page import="java.text.SimpleDateFormat" %>
        <link rel="stylesheet" type="text/css" href="style.css">
    </head>
    <body>
        <form style="max-width: 900px">
            <h2>Patient Details</h2>
        

        <%
            PreparedStatement ps = null;
            
            try{
                // Declaration of variables
                String noIC;
                String name;
                String gender;
                String noTel;
                String date;
                String rDate;
                String time;
                String address;
                String allergy;

                // Request parameters from the form
                noIC = request.getParameter("noIC");
                name = request.getParameter("name");
                gender = request.getParameter("gender");
                noTel = request.getParameter("noTel");
                date = request.getParameter("date");
                rDate = request.getParameter("rDate");
                java.util.Date currentDate = new java.util.Date();
                java.text.SimpleDateFormat timeFormat = new java.text.SimpleDateFormat("HH:mm:ss");
                time = timeFormat.format(currentDate);
                address = request.getParameter("address");
                allergy = request.getParameter("allergy");
                
                String sqlInsertPatient = "INSERT INTO Patient"
                        + "(patient_IC, patient_Name, patient_Gender, "
                        + "patient_PhoneNumber, patient_DateOfBirth, "
                        + "patient_RegistrationDate, patient_RegistrationTime, "
                        + "patient_Address, patient_Allergy) "
                        + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
                        
                ps = connection.prepareStatement(sqlInsertPatient);
                ps.setString(1, noIC);
                ps.setString(2, name);
                ps.setString(3, gender);
                ps.setString(4, noTel);
                ps.setString(5, date);
                ps.setString(6, rDate);
                ps.setString(7, time);
                ps.setString(8, address);
                ps.setString(9, allergy);
                
                int i = ps.executeUpdate();

                if (i > 0) {
                    // Format the date to dd/MM/yyyy for display
                    SimpleDateFormat dbFormat = new SimpleDateFormat("yyyy-MM-dd");
                    SimpleDateFormat displayFormat = new SimpleDateFormat("dd/MM/yyyy");
                    String formattedDate = displayFormat.format(dbFormat.parse(date));
                    String formattedRDate = displayFormat.format(dbFormat.parse(rDate));
                    out.println("<script>alert('Register Patient Successful!');</script>");
                    out.println("<table>");
                    out.println("<thead>");
                    out.println("<tr><th>Name</th><th>IC Number</th><th>Gender</th><th>Phone Number</th><th>Date of Birth</th><th>Registration Date</th><th>Registration Time</th><th>Address</th><th>Allergy</th></tr>");
                    out.println("</thead>");
                    out.println("<tbody>");
                    out.println("<tr>");
                    out.println("<td>" + name + "</td>");
                    out.println("<td>" + noIC + "</td>");
                    out.println("<td>" + gender + "</td>");
                    out.println("<td>" + noTel + "</td>");
                    out.println("<td>" + formattedDate + "</td>");
                    out.println("<td>" + formattedRDate + "</td>");
                    out.println("<td>" + time + "</td>");
                    out.println("<td>" + address + "</td>");
                    out.println("<td>" + allergy + "</td>");
                    out.println("</tr>");
                    out.println("</tbody>");
                    out.println("</table>");
                } else {
                    out.println("<script>alert('Failed to Register Patient');</script>");
                }
            } catch (SQLException sqlError) {
                request.setAttribute("Error", sqlError);
                out.println(sqlError);
            } catch (java.text.ParseException parseError) {
                out.println("Date Parsing Error: " + parseError.getMessage());
            } finally {
                if (ps != null) {
                    ps.close();
                }
                if (connection != null) {
                    connection.close();
                }
            }
        %>
        <div style="text-align: center">
        <input type="button" value="Back" onclick="window.location.href = 'clerkPatientRegister.jsp'">
        </div>
        </form>
        
    </body>
</html>
