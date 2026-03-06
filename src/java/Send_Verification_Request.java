

import connection.Dbconnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/Send_Verification_Request")
public class Send_Verification_Request extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("email") == null) {
            response.getWriter().println("<script>alert('Session expired. Please login.'); window.location='Company_Login.jsp';</script>");
            return;
        }

        // ----------- GET FORM PARAMETERS ---------------
        int studentId = Integer.parseInt(request.getParameter("student_id"));
        String studentName = request.getParameter("student_name");
        String studentEmail = request.getParameter("student_email");
        String uniRollNo = request.getParameter("uni_roll_no");
        String institution = request.getParameter("institution");
        String branch = request.getParameter("branch");
        String passedOut = request.getParameter("passedout_yr");

        int collegeId = Integer.parseInt(request.getParameter("college_id"));
        String collegeEmail = request.getParameter("college_email");

        String companyName = request.getParameter("company_name");
        String companyEmail = request.getParameter("company_email");
        String doc_type=request.getParameter("doc_type");
        String doc_id=request.getParameter("doc_id");

        Connection conn = null;
        PreparedStatement pstInsert = null;
        PreparedStatement pstUpdate = null;

       try {
            Dbconnection db = new Dbconnection();
            conn = db.getConnection();

            String sql = "INSERT INTO verification_requests "
                       + "(student_id, student_name, student_email, uni_roll_no, institution, branch, passedout_yr, "
                       + "college_id, college_email, company_name, company_email, status,doc_type,doc_id,status2) "
                       + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'pending',?,?,'NO')";

            pstInsert = conn.prepareStatement(sql);
            pstInsert.setInt(1, studentId);
            pstInsert.setString(2, studentName);
            pstInsert.setString(3, studentEmail);
            pstInsert.setString(4, uniRollNo);
            pstInsert.setString(5, institution);
            pstInsert.setString(6, branch);
            pstInsert.setString(7, passedOut);
            pstInsert.setInt(8, collegeId);
            pstInsert.setString(9, collegeEmail);
            pstInsert.setString(10, companyName);
            pstInsert.setString(11, companyEmail);
            pstInsert.setString(12, doc_type);
            pstInsert.setString(13, doc_id);
            

            int rows = pstInsert.executeUpdate();

            if (rows > 0) {

                // ---------------------------------------------------
                // 2️⃣ UPDATE STATUS → requested (company sent request)
                // ---------------------------------------------------
                String updateSQL = "UPDATE verification_requests "
                        + "SET status='requested' "
                        + "WHERE student_email=? AND doc_id=? AND company_email=?";

                pstUpdate = conn.prepareStatement(updateSQL);
                pstUpdate.setString(1, studentEmail);
                pstUpdate.setString(2, doc_id);
                pstUpdate.setString(3, companyEmail);
                pstUpdate.executeUpdate();

                // SUCCESS
                session.setAttribute("msg", "Verification request sent to college successfully!");
                response.sendRedirect("Req_College.jsp");

            } else {
                session.setAttribute("msg", "Failed to send verification request.");
                response.sendRedirect("Req_College.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("msg", "Error: " + e.getMessage());
            response.sendRedirect("Req_College.jsp");

        } finally {
            try { if (pstInsert != null) pstInsert.close(); } catch (Exception ignored) {}
            try { if (pstUpdate != null) pstUpdate.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    }
}
