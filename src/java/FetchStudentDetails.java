

import connection.Dbconnection;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/fetch_student_details")
public class FetchStudentDetails extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String uni = request.getParameter("uni_roll_no");
        HttpSession session = request.getSession();

        if (uni == null || uni.trim().isEmpty()) {
            session.setAttribute("msg", "Please enter a roll number.");
            response.sendRedirect("Upload_student_details.jsp");
            return;
        }

        try {
            Dbconnection db = new Dbconnection();
            Connection conn = db.getConnection();

            PreparedStatement pst = conn.prepareStatement(
                "SELECT name, email, institution, branch, passedout_yr ,id FROM student_register WHERE uni_num = ?"
            );
            pst.setString(1, uni);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                request.setAttribute("found", "true");
                request.setAttribute("uni_roll_no", uni);
                request.setAttribute("name", rs.getString("name"));
                request.setAttribute("email", rs.getString("email"));
                request.setAttribute("institution", rs.getString("institution"));
                request.setAttribute("branch", rs.getString("branch"));
                request.setAttribute("passedout_yr", rs.getString("passedout_yr"));
                request.setAttribute("id", rs.getInt("id"));
                RequestDispatcher rd = request.getRequestDispatcher("Upload_student_details.jsp");
                rd.forward(request, response);
            } else {
                session.setAttribute("msg", "No student found with roll number: " + uni);
                response.sendRedirect("Upload_student_details.jsp");
            }

            rs.close();
            pst.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "Server error while fetching student.");
            response.sendRedirect("Upload_student_details.jsp");
        }
    }
}
