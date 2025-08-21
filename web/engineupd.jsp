<%@page contentType="text/html" pageEncoding="UTF-8" import= "java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>JSP Page</title>
</head>
<body>
<%
    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mrcar", "root", "");
        Statement stmt = con.createStatement();

        String cstatus = request.getParameter("text1");
        String cvinnumber = request.getParameter("text2");

        String query;

        if (cstatus == null || cstatus.trim().isEmpty()) {
            query = "UPDATE engine SET status = NULL WHERE vinnumber = '" + cvinnumber + "'";
        } else {
            query = "UPDATE engine SET status = '" + cstatus + "' WHERE vinnumber = '" + cvinnumber + "'";
        }

        stmt.executeUpdate(query);
        con.close();

        out.println("Values updated successfully.");
    } catch (ClassNotFoundException ex) {
        out.println("Error: MySQL Driver not found - " + ex.getMessage());
    } catch (SQLException ex) {
        out.println("SQL Error: " + ex.getMessage());
    }
%>
</body>
</html>
