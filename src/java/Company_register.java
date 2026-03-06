
import connection.Dbconnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/Company_register")
public class Company_register extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String companyName = request.getParameter("company_name");
        String companyCode = request.getParameter("company_code");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");
        String address = request.getParameter("address");
        String industry = request.getParameter("industry");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirm_password");

        HttpSession session = request.getSession();

        // ✅ Check password match
        if (!password.equals(confirmPassword)) {
            session.setAttribute("msg", "Passwords do not match!");
            response.sendRedirect("Company_register.jsp?status=password_mismatch");
            return;
        }

        Connection conn = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            Dbconnection db = new Dbconnection();
            conn = db.getConnection();

            // ✅ Check for duplicates: email, company_code, username
            String checkSql = "SELECT * FROM company_register WHERE email=? OR company_code=? OR username=?";
            pst = conn.prepareStatement(checkSql);
            pst.setString(1, email);
            pst.setString(2, companyCode);
            pst.setString(3, username);
            rs = pst.executeQuery();

            if (rs.next()) {
                String existing = "";
                if (email.equals(rs.getString("email"))) existing = "Email already registered!";
                else if (companyCode.equals(rs.getString("company_code"))) existing = "Company code already used!";
                else if (username.equals(rs.getString("username"))) existing = "Username already taken!";

                session.setAttribute("msg", existing);
                response.sendRedirect("Company_register.jsp?status=duplicate");
                return;
            }

            // ✅ Insert new company
            String insertSql = "INSERT INTO company_register "
                    + "(company_name, company_code, email, contact, address, industry, username, password) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

            pst = conn.prepareStatement(insertSql);
            pst.setString(1, companyName);
            pst.setString(2, companyCode);
            pst.setString(3, email);
            pst.setString(4, contact);
            pst.setString(5, address);
            pst.setString(6, industry);
            pst.setString(7, username);
            pst.setString(8, password);

            int rows = pst.executeUpdate();

            if (rows > 0) {
                session.setAttribute("msg", "Registration Successful! Please login.");
                response.sendRedirect("Company_Login.jsp?status=success");
            } else {
                session.setAttribute("msg", "Registration failed. Try again.");
                response.sendRedirect("Company_register.jsp?status=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "Server error. Please try later.");
            response.sendRedirect("Company_register.jsp?status=error");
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
