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
            String ctyre = request.getParameter("text2");
            String cyear = request.getParameter("text3"); 
            String cvinnumber = request.getParameter("text4");
//            String stdspname = request.getParameter("text4");
//            String query = "insert into pradeep values('"+cname+"','"+cmodel+"','"+ctyre+"');" ;
            String query = "insert into wheel values('"+cname+"','"+ctyre+"',"+cyear+","+cvinnumber+");" ;
            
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
