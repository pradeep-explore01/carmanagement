<%-- 
    Document   : select
    Created on : 18-Nov-2024, 7:09:37 pm
    Author     : pradeep
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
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

            ResultSet rs=stmt.executeQuery("select * from roadside;");

            while( rs.next())
            {

//            out.println( rs.getInt(1)+"  "+rs.getString(2)+ " "+rs.getString(3)+" "+rs.getString(4)+"<br> ");
              out.println( rs.getString(1)+" "+rs.getInt(2)+" "+rs.getString(3)+"<br>");
//            String query = "insert into Engine values('"+cname+"'"+mobilenumber+"'"+mailid+"');" ;
            

            }

            con.close();
            
            out.println(" ok");
             
               }
            catch(ClassNotFoundException ex)
            {
            ex.getMessage();
            }
            
           
            

        %>
    </body>
</html>
