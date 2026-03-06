

import connection.Dbconnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/College_register")
public class College_register extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String collegeName = request.getParameter("college_name");
        String collegeCode = request.getParameter("college_code");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");
        String address = request.getParameter("address");
        String affiliation = request.getParameter("affiliation");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirm_password");

        HttpSession session = request.getSession();

        if (!password.equals(confirmPassword)) {
            session.setAttribute("msg", "Passwords do not match!");
            response.sendRedirect("College_register.jsp?status=password_mismatch");
            return;
        }

        Connection conn = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            Dbconnection db = new Dbconnection();
            conn = db.getConnection();

            // ✅ Check if email, code, or username already exists
            String checkSql = "SELECT * FROM college_register WHERE email=? OR college_code=? OR username=?";
            pst = conn.prepareStatement(checkSql);
            pst.setString(1, email);
            pst.setString(2, collegeCode);
            pst.setString(3, username);
            rs = pst.executeQuery();

            if (rs.next()) {
                String existing = "";
                if (email.equals(rs.getString("email"))) existing = "Email already registered!";
                else if (collegeCode.equals(rs.getString("college_code"))) existing = "College code already used!";
                else if (username.equals(rs.getString("username"))) existing = "Username already taken!";

                session.setAttribute("msg", existing);
                response.sendRedirect("College_register.jsp?status=duplicate");
                return;
            }

            // ✅ Insert new college
            String insertSql = "INSERT INTO college_register "
                    + "(college_name, college_code, email, contact, address, affiliation, username, password) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

            pst = conn.prepareStatement(insertSql);
            pst.setString(1, collegeName);
            pst.setString(2, collegeCode);
            pst.setString(3, email);
            pst.setString(4, contact);
            pst.setString(5, address);
            pst.setString(6, affiliation);
            pst.setString(7, username);
            pst.setString(8, password);

            int rows = pst.executeUpdate();

            if (rows > 0) {
                session.setAttribute("msg", "Registration Successful! Please login.");
                response.sendRedirect("College_login.jsp?status=success");
            } else {
                session.setAttribute("msg", "Registration failed. Try again.");
                response.sendRedirect("College_register.jsp?status=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "Server error. Please try later.");
            response.sendRedirect("College_register.jsp?status=error");
        } finally {
            try {
                if (rs != null) rs.close();
                if (pst != null) pst.close();
                if (conn != null) conn.close();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        }
    }
}
