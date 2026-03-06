import connection.Dbconnection;
import java.io.*;
import java.nio.file.Paths;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/student_register")
@MultipartConfig(maxFileSize = 1024 * 1024 * 10) // 10 MB limit for image
public class student_register extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(true);

        // Get form data
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String dob = request.getParameter("dob");
        String institution = request.getParameter("institution");
        String branch = request.getParameter("branch");
        String passedOut = request.getParameter("passed_out");
        String uniNum = request.getParameter("uni_num");
        String mobile_num = request.getParameter("Mobile_num");

        // Get profile image
       
            Part imagePart = request.getPart("profile_image"); // get the uploaded image
            InputStream imageInputStream = null;
            if (imagePart != null && imagePart.getSize() > 0) {
                imageInputStream = imagePart.getInputStream();
            }

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            Dbconnection db = new Dbconnection();
            conn = db.getConnection();

            // Check for duplicate Email or University Number
            String checkQuery = "SELECT * FROM student_register WHERE email = ? OR uni_num = ?";
            pstmt = conn.prepareStatement(checkQuery);
            pstmt.setString(1, email);
            pstmt.setString(2, uniNum);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                session.setAttribute("msg", "Email or University Number already registered!");
                response.sendRedirect("student_register.jsp?status=duplicate");
                return;
            }

            // Determine upload directory inside web app
           
            // Insert student details into DB including image path
            String sql = "INSERT INTO student_register "
                    + "(name, email, username, password, dob, institution, passedout_yr, branch, uni_num, mobile_num, profile_image) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, email);
            pstmt.setString(3, username);
            pstmt.setString(4, password);
            pstmt.setString(5, dob);
            pstmt.setString(6, institution);
            pstmt.setString(7, passedOut);
            pstmt.setString(8, branch);
            pstmt.setString(9, uniNum); 
            pstmt.setString(10, mobile_num);
            if (imageInputStream != null) {
                pstmt.setBlob(11, imageInputStream);
            } else {
                pstmt.setNull(11, java.sql.Types.BLOB);
            } // save image path

            int rows = pstmt.executeUpdate();

            if (rows > 0) {
                session.setAttribute("msg", "Registration Successful!");
                response.sendRedirect("student_login.jsp?status=success");
            } else {
                session.setAttribute("msg", "Registration Failed!");
                response.sendRedirect("student_register.jsp?status=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "Error occurred during registration!");
            response.sendRedirect("student_register.jsp?status=error");
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (Exception ex) {
                ex.printStackTrace();
            }
        }
    }
}
