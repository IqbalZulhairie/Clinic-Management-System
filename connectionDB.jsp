<html>
    <head>
        <title>Registration Details</title>
    </head>
    <body>
        <%@include file="connectionDB.jsp" %>
        
        <%
            PreparedStatement SQLpatientIC = null;
            Statement SQLdoctorIC = null;
            PreparedStatement psTreatment = null;

            try {
                // Declaration of variables
                String treatmentID = request.getParameter("treatmentID");
                String patientIC = request.getParameter("patientIC");
                String treatmentDate = request.getParameter("treatmentDate");
                String treatmentTime = request.getParameter("treatmentTime");
                String illness = request.getParameter("illness");
                String doctorIC = request.getParameter("doctorIC");

                // SQL query to select patient_IC from Patient
                String selectPatientIC = "SELECT patient_IC FROM Patient WHERE patient_IC = ?";

                // Execute the SQL query
                SQLpatientIC = connection.prepareStatement(selectPatientIC);
                SQLpatientIC.setString(1, patientIC);
                ResultSet rsPatientIC = SQLpatientIC.executeQuery();
                
                // SQL query to select employee_IC from Employee
                    String selectDoctorIC = "SELECT employee_IC FROM Employee "
                    + "WHERE employee_Position = 'D' AND employee_IC = '"+doctorIC+"' ";

                    // Execute the SQL query
                    SQLdoctorIC = connection.createStatement();
                    ResultSet rsDoctorIC = SQLdoctorIC.executeQuery(selectDoctorIC);

                if (rsPatientIC.next() && rsDoctorIC.next()) {
                
                    String sqlInsertTreatment = "INSERT INTO Treatment "
                        + "(treatment_IdTreatment, treatment_PatientIC, treatment_Date, treatment_Time, treatment_Illness, treatment_employeeIC) "
                        + "VALUES (?, ?, ?, ?, ?, ?)";
                        
                    psTreatment = connection.prepareStatement(sqlInsertTreatment);
                    psTreatment.setString(1, treatmentID);
                    psTreatment.setString(2, patientIC);
                    psTreatment.setString(3, treatmentDate);
                    psTreatment.setString(4, treatmentTime);
                    psTreatment.setString(5, illness);
                    psTreatment.setString(6, doctorIC);

                    int i = psTreatment.executeUpdate();
                    if(i>0){
                        out.println("<script>alert('Treatment Registered Succefully');"
                    + "window.location.href='clerkTreatmentRegister.jsp';</script>");
                    }
                    else{
                        out.println("<script>alert('Failed To Register Treatment');"
                    + "window.location.href='clerkTreatmentRegister.jsp';</script>");
                    }
                    
                } 
                else 
                {
                    out.println("<script>alert('Patient IC / Doctor IC is Not Exist!');"
                    + "window.location.href='clerkTreatmentRegister.jsp';</script>");
                }
            } catch (SQLException sqlError) {
                request.setAttribute("Error", sqlError);
                out.println(sqlError);
            } finally {
                if (SQLdoctorIC != null) {
                    try {
                        SQLdoctorIC.close();
                    } catch (SQLException e) {
                        out.println(e);
                    }
                }
                if (SQLpatientIC != null) {
                    try {
                        SQLpatientIC.close();
                    } catch (SQLException e) {
                        out.println(e);
                    }
                }
                if (connection != null) {
                    try {
                        connection.close();
                    } catch (SQLException e) {
                        out.println(e);
                    }
                }
            }
        %>
    </body>
</html>