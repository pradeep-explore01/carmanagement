<%-- 
    Document   : insert
    Created on : 22-Nov-2024, 2:23:29 pm
    Author     : pradeep
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import= "java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
         try
            {
            Class.forName("com.mysql.jdbc.Driver");
              Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mrcar", "root", "");
               Statement stmt=con.createStatement();

            String cname = request.getParameter("text1");
            String cmodel = request.getParameter("text2");
            String cyear = request.getParameter("text3"); 
            String cvinnumber = request.getParameter("text4");
            String query = "insert into Engine values('"+cname+"','"+cmodel+"',"+cyear+","+cvinnumber+");" ;

            
            stmt.executeUpdate(query);
            con.close();
            
            out.println(" values inserted");
             
               }
            catch(ClassNotFoundException ex)
            {
            ex.getMessage();
            }
                 
            %>
    </body>
</html>
