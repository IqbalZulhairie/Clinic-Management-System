<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login</title>
    </head>
    <body>
        <%@include file="connectionDB.jsp" %>
        
        <%
            //create session for loginID
            if(request.getParameter("submit") != null){
                String loginID = request.getParameter("loginID");
                session.setAttribute("loginID", loginID);
            }
            //get usrname&pw from login.jsp
            String ID = request.getParameter("loginID");
            String password = request.getParameter("password");
            
            try{
                Statement statementSQL = connection.createStatement();
                
                //check loginID&pw value from table Login from database
                String querySelectLogin = "SELECT login_loginID, login_password "
                        + "FROM Login "
                        + "WHERE login_loginID = '"+ID+"' "
                        + "AND login_password = '"+password+"' ";
                        
                //to execute query SQL statement as a result set
                //hanya select guna Resultset
                ResultSet rowLogin = statementSQL.executeQuery(querySelectLogin);
                
                //declare variable to assign value from table login to this variable
                String loginID ="";
                String loginPassword ="";
                
                //Resultset+WHERE perlu guna if
                if(rowLogin.next())
                {
                    //retrieve value from table login and assign to declared variable
                    loginID = rowLogin.getString("login_loginID");
                    loginPassword = rowLogin.getString("login_password");
                    
                    //get value from table employee from database
                    String querySelectEmployee = "SELECT employee_Name, employee_Position "
                        + "FROM Employee "
                        + "WHERE employee_loginID = '"+loginID+"' ";

                    //execute query to find the specific data in table employee
                    ResultSet rowEmployee = statementSQL.executeQuery(querySelectEmployee);

                    String Name = "";
                    String Type = "";

                    if(rowEmployee.next())
                    {
                        Name = rowEmployee.getString("employee_Name");
                        Type = rowEmployee.getString("employee_Position");
                        //set session to Name and Position
                        session.setAttribute("Name", Name);
                        session.setAttribute("Type", Type);
                        
                        if(Type.equals("C")){
                            //display directly to clerkMenu.jsp
                            response.sendRedirect("clerkMenu.jsp");
                        }//end if(Type.equals("C"))
                        else if(Type.equals("D")){
                            response.sendRedirect("doctorMenu.jsp");
                        }//end if(Type.equals("D"))
                        else if(Type.equals("P")){
                            response.sendRedirect("pharmacyMenu.jsp");
                        }//end if(Type.equals("P"))

                    }//end if(rowEmployee)
                }// end (rowLogin.next())
                else
                    out.println("<script>alert('ID/Password Incorrect!'); " 
                            + "window.history.back();</script>"); 
                    
            }//end try
            catch(SQLException sqlExp)
            {
                request.setAttribute("Error : ", sqlExp);
                out.println(sqlExp);
            }//end catch
            finally
            {
                if(connection != null)
                    connection.close();
            }//end finally
        %>
    </body>
</html>