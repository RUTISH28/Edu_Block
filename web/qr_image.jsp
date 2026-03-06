<%@ page import="java.sql.*,java.io.*,java.util.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
    "http://www.w3.org/TR/html4/loose.dtd">
<%
    int uid = Integer.parseInt(request.getParameter("name"));
    String connectionURL = "jdbc:mysql://localhost:3306/edu_block";
    ResultSet rs = null;
    PreparedStatement psmnt = null;
    InputStream sImage = null;
    Connection con = null;

    try {
        Class.forName("com.mysql.jdbc.Driver").newInstance();
        con = DriverManager.getConnection(connectionURL, "root", "admin");

        psmnt = con.prepareStatement("SELECT qr_bytes FROM student_documents WHERE id = ?");
        psmnt.setInt(1, uid);
        rs = psmnt.executeQuery();

        if (rs.next()) {
            sImage = rs.getBinaryStream("qr_bytes");
            response.setContentType("image/png");

            // Using the existing OutputStream
            OutputStream out1 = response.getOutputStream();
            byte[] buffer = new byte[4096];
            int bytesRead;

            while ((bytesRead = sImage.read(buffer)) != -1) {
                out1.write(buffer, 0, bytesRead);
            }

            out1.flush(); // Ensure all data is sent
        } else {
            out.println("No image found for the given ID.");
        }

    } catch (Exception ex) {
        out.println("Error: " + ex.getMessage());
        ex.printStackTrace();
    } finally {
        // Close the resources
        if (rs != null) try { rs.close(); } catch (SQLException e) { /* Ignore */ }
        if (psmnt != null) try { psmnt.close(); } catch (SQLException e) { /* Ignore */ }
        if (con != null) try { con.close(); } catch (SQLException e) { /* Ignore */ }
    }
%>