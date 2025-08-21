<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Record</title>
    </head>
    <body>
        <%
            String name = request.getParameter("text1");
            Connection con = null;
            PreparedStatement pstmt = null;

            try {
                Class.forName("com.mysql.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mrcar", "root", "");
                String query = "DELETE FROM pradeep WHERE name = ?";
                pstmt = con.prepareStatement(query);
                pstmt.setString(1, name);

                int rowsAffected = pstmt.executeUpdate();

                if (rowsAffected > 0) {
                    out.println("<h3>Record with name '" + name + "' deleted successfully!</h3>");
                } else {
                    out.println("<h3>No record found with name '" + name + "'!</h3>");
                }
            } catch (ClassNotFoundException e) {
                out.println("<h3>Error: JDBC Driver not found!</h3>");
                e.printStackTrace();
            } catch (SQLException e) {
                out.println("<h3>Error: Unable to delete record!</h3>");
                e.printStackTrace();
            } finally {
                // Close resources
                if (pstmt != null) try { pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
                if (con != null) try { con.close(); } catch (SQLException e) { e.printStackTrace(); }
            }
        %>
    </body>
</html>
